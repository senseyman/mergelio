import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_server.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/feedback.dart';
import '../../state/forge_actions.dart';
import '../../state/settings_controller.dart';
import '../workspace/forge_presentation.dart';

// Writing to a forge from anywhere in the app: the gate every write passes,
// and how a write's failure or block is worded.

/// What a failed write tells the person, worded for [server].
String forgeWriteMessage(Object error, AppLocalizations l, ForgeServer server) {
  final forge = forgeServerDisplayName(server);
  return switch (error) {
    ForgeForbidden() => l.fwErrForbidden(forge),
    ForgeDiffMoved() => l.fwErrDiffMoved(forge),
    ForgeDraftsPending() => l.fwErrDraftsPending(forge),
    ForgeRejected(:final reason) when reason.isNotEmpty => l.fwErrRejected(
      forge,
      reason,
    ),
    ForgeRejected() => l.fwErrRejectedNoReason(forge),
    _ => forgePanelMessage(error, l, server),
  };
}

/// Why writing is blocked on [repoPath] right now, worded for the person,
/// or null when it may be tried. While the token is still being asked
/// about, says so: nothing may be sent before the answer is in.
String? forgeWriteBlockedText(
  WidgetRef ref,
  AppLocalizations l,
  String repoPath,
  ForgeServer server,
) => _blockedText(
  l,
  server,
  enabled: ref.watch(settingsProvider.select((s) => s.forgeWritesEnabled)),
  access: ref.watch(forgeWriteAccessProvider(repoPath)),
);

String? _blockedText(
  AppLocalizations l,
  ForgeServer server, {
  required bool enabled,
  required AsyncValue<ForgeWriteAccess?> access,
}) {
  if (enabled && access.isLoading) return l.fwCheckingAccess;
  if (enabled && access.hasError) {
    return forgePanelMessage(access.error!, l, server);
  }
  final value = access.valueOrNull;
  return switch (writeBlock(enabled: enabled, access: value)) {
    null => null,
    WriteBlock.off => l.fwBlockedOff,
    WriteBlock.noForge => l.fwBlockedNoForge,
    WriteBlock.noToken => l.fwBlockedNoToken(forgeServerDisplayName(server)),
    WriteBlock.readOnly => l.fwBlockedReadOnly((value! as WriteReadOnly).scope),
  };
}

/// Whether something can be written to the forge from a form in the app,
/// rather than on the forge's own page in the browser.
sealed class InAppWrite {
  const InAppWrite();
}

class InAppYes extends InAppWrite {
  const InAppYes();
}

/// Writing is blocked, for [block]; [scope] is the one a read-only token
/// lacks.
class InAppNo extends InAppWrite {
  final WriteBlock block;
  final String? scope;
  const InAppNo(this.block, [this.scope]);
}

/// The forge could not be asked.
class InAppUnknown extends InAppWrite {
  const InAppUnknown();
}

/// Whether forge actions are on and the token may write on [repoPath]. Asks
/// the forge only when they are on. An answer that does not come is
/// unknown, not no: the caller tells the person, rather than sending them
/// to the browser silently.
Future<InAppWrite> mayWriteInApp(
  ProviderContainer container,
  String repoPath,
) async {
  final enabled = container.read(settingsProvider).forgeWritesEnabled;
  if (!enabled) return const InAppNo(WriteBlock.off);
  try {
    final access = await container.read(
      forgeWriteAccessProvider(repoPath).future,
    );
    final block = writeBlock(enabled: enabled, access: access);
    if (block == null) return const InAppYes();
    return InAppNo(block, access is WriteReadOnly ? access.scope : null);
  } on Object {
    // Asked again next time, rather than keeping the failure for the
    // session.
    container.invalidate(forgeWriteAccessProvider(repoPath));
    return const InAppUnknown();
  }
}

/// Sends one write to the forge of [repoPath] through [container], and tells
/// the person when it fails. True when the forge took it; [succeeded] then
/// runs with what the write returned, and says so itself.
///
/// Checks that writes are on and the token may write before anything goes
/// out. When no answer came, so the write may have landed, [maybeSent] runs
/// to show whether it did, and [maybeSentText] says so in place of the
/// usual words about a conversation. [handle] sees a forge failure first and returns
/// true when it has told the person itself. On a refusal of the token the
/// write access is asked about again.
Future<bool> runRepoForgeWrite<T>(
  ProviderContainer container, {
  required AppLocalizations l,
  required String repoPath,
  required ForgeServer server,
  required Future<T> Function(ForgeActions actions) write,
  required void Function(T result) succeeded,
  void Function()? maybeSent,
  String? maybeSentText,
  bool Function(ForgeError error)? handle,
}) async {
  final toast = container.read(toastProvider.notifier);
  void failed([String? why]) => toast.show(
    l.fwFailed(forgeServerDisplayName(server)),
    description: why,
    kind: ToastKind.error,
  );
  late final T result;
  try {
    // Checked here, where every write passes, not only by what the composer
    // enables: no caller may send while writes are off or the token is
    // known to be read-only.
    final enabled = container.read(settingsProvider).forgeWritesEnabled;
    final access = enabled
        ? await container.read(forgeWriteAccessProvider(repoPath).future)
        : null;
    if (writeBlock(enabled: enabled, access: access) != null) {
      failed(
        _blockedText(l, server, enabled: enabled, access: AsyncData(access)),
      );
      return false;
    }
    final actions = await container.read(forgeActionsProvider(repoPath).future);
    if (actions == null) throw const ForgeNotVisible();
    result = await write(actions);
  } on ForgeError catch (e) {
    if (handle?.call(e) ?? false) return false;
    toast.show(
      l.fwFailed(forgeServerDisplayName(server)),
      // With no answer the write may still have landed; sending it again
      // blind would post it twice.
      description: e is ForgeOffline
          ? maybeSentText ?? l.fwMaybeSent
          : forgeWriteMessage(e, l, server),
      kind: ToastKind.error,
    );
    // Shows whether it landed, so the person can tell before resending.
    if (e is ForgeOffline) maybeSent?.call();
    if (e is ForgeForbidden || e is ForgeUnauthenticated) {
      container.invalidate(forgeWriteAccessProvider(repoPath));
    }
    return false;
  }
  // Anything else — an argument a write refused before sending, or a bug —
  // must still read as a failed write and give the composer back, rather
  // than escape as an unhandled error with the buttons left disabled.
  on Object {
    failed();
    return false;
  }
  succeeded(result);
  return true;
}
