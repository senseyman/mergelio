import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'repo_data.dart';
import 'retention.dart';
import 'workspace.dart';

/// Lets go of a repository's state once no tab shows it any more: the
/// providers [RepoRetention] keeps alive (its terminal session among them),
/// and the history and refs cached for it. A repository opened again is
/// kept again. A profile switch that swaps the open tabs out counts as
/// closing them.
class ClosedTabCleanup {
  ClosedTabCleanup(Ref ref) {
    // Selected as one string: a set compares by identity, so every tab
    // switch or dashboard toggle would run this with the same tabs.
    ref.listen<String>(
      workspaceProvider.select((w) => w.tabs.map((t) => t.path).join('\u0000')),
      (previousKey, nextKey) {
        Set<String> paths(String? key) =>
            key == null || key.isEmpty ? const {} : key.split('\u0000').toSet();
        final retention = ref.read(repoRetentionProvider);
        final before = paths(previousKey);
        final next = paths(nextKey);
        for (final path in next) {
          if (!before.contains(path)) retention.reopen(path);
        }
        for (final path in before) {
          if (next.contains(path)) continue;
          retention.release(path);
          forgetRepoCaches(path);
        }
      },
    );
  }
}

/// Kept alive by the app shell for the app's lifetime.
final closedTabCleanupProvider = Provider<ClosedTabCleanup>(
  ClosedTabCleanup.new,
);
