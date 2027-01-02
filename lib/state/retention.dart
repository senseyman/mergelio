import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Keeps per-repository providers alive while the repository's tab is open.
///
/// A repository's data has to outlive the widgets that show it, so switching
/// back to a tab paints at once instead of reading everything again. It must
/// not outlive the tab: a session that opens and closes many repositories
/// would otherwise keep every history it ever loaded. A provider declared
/// autoDispose calls [hold] on every build; closing the tab calls [release],
/// and whatever nothing on screen still listens to is then let go.
class RepoRetention {
  final _links = <String, Set<KeepAliveLink>>{};

  /// Repositories released and not opened since. Something still reading one
  /// — an operation that outlived its tab — must not hold it again, or the
  /// closed repository would be kept for the rest of the session.
  final _released = <String>{};

  /// Keeps the provider building with [ref] alive until [repoPath] is
  /// released. Riverpod drops keep-alive links on every rebuild, so this
  /// belongs at the start of the build, before anything is awaited.
  void hold(Ref<Object?> ref, String repoPath) {
    if (_released.contains(repoPath)) return;
    final link = ref.keepAlive();
    final held = _links.putIfAbsent(repoPath, () => {})..add(link);
    ref.onDispose(() {
      held.remove(link);
      if (held.isEmpty && identical(_links[repoPath], held)) {
        _links.remove(repoPath);
      }
    });
  }

  /// Lets go of everything held for [repoPath]. Providers still listened to
  /// stay until their listeners leave, and then go as any autoDispose does.
  void release(String repoPath) {
    _released.add(repoPath);
    final held = _links.remove(repoPath);
    if (held == null) return;
    for (final link in held.toList()) {
      link.close();
    }
  }

  /// Lets [repoPath] be held again, once a tab shows it after a release.
  void reopen(String repoPath) => _released.remove(repoPath);

  /// How many providers [repoPath] currently holds alive.
  @visibleForTesting
  int heldFor(String repoPath) => _links[repoPath]?.length ?? 0;
}

final repoRetentionProvider = Provider<RepoRetention>((_) => RepoRetention());

/// Keeps the [capacity] most recently built entries of an autoDispose family
/// alive after their last listener, and lets older ones go.
///
/// For answers about things that never change, such as a commit named by its
/// full object id: reading one again is wasted work, yet keeping every one
/// the session ever asked about grows without end.
class RecentKeepAlive<K> {
  final int capacity;
  RecentKeepAlive(this.capacity);

  // Insertion order is recency: a build moves its key last.
  final _links = <K, KeepAliveLink>{};

  /// Called on every build of the entry for [key], like [RepoRetention.hold].
  void keep(Ref<Object?> ref, K key) {
    final link = ref.keepAlive();
    _links.remove(key);
    _links[key] = link;
    ref.onDispose(() {
      if (identical(_links[key], link)) _links.remove(key);
    });
    while (_links.length > capacity) {
      _links.remove(_links.keys.first)!.close();
    }
  }
}
