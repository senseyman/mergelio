import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/forge/forge_actions.dart';
import 'forge.dart';
import 'settings_controller.dart';

/// Writes to the forge of the repository at [path], or null when it is not
/// on one, or its forge cannot take writes.
///
/// Does not look at the setting that allows writes: what may be sent is
/// decided by [forgeWriteAccessProvider], and the caller checks it.
final forgeActionsProvider = FutureProvider.family<ForgeActions?, String>((
  ref,
  path,
) async {
  final forge = await ref.watch(forgeProvider(path).future);
  return forge is ForgeActions ? forge as ForgeActions : null;
});

/// What the token for [path]'s forge may write, or null when writes are
/// switched off or there is no writable forge.
///
/// With writes switched off nothing is asked, so a person who never turns
/// them on never spends a request on it. Once asked, the answer is kept for
/// the session — it changes only when the token does, and a new token
/// rebuilds the forge this watches. A write the forge refuses is the other
/// reason to ask again; the caller invalidates this then.
final forgeWriteAccessProvider =
    FutureProvider.family<ForgeWriteAccess?, String>((ref, path) async {
      final enabled = ref.watch(
        settingsProvider.select((s) => s.forgeWritesEnabled),
      );
      if (!enabled) return null;
      final actions = await ref.watch(forgeActionsProvider(path).future);
      if (actions == null) return null;
      return actions.writeAccess();
    });
