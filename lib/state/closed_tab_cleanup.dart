import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'repo_data.dart';
import 'retention.dart';
import 'workspace.dart';

/// Lets go of a repository's state once no tab shows it any more: the
/// providers [RepoRetention] keeps alive (its terminal session among them),
/// and the history and refs cached for it. A repository opened again is
/// kept again. A profile switch that swaps the open tabs out counts as closing them.
class ClosedTabCleanup {
  ClosedTabCleanup(Ref ref) {
    ref.listen<Set<String>>(
      workspaceProvider.select((w) => {for (final t in w.tabs) t.path}),
      (previous, next) {
        final retention = ref.read(repoRetentionProvider);
        final before = previous ?? const <String>{};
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
