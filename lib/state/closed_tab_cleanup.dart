import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'repo_data.dart';
import 'retention.dart';
import 'workspace.dart';

/// Lets go of a repository's state once no tab shows it any more: the
/// providers [RepoRetention] keeps alive, and the history and refs cached for
/// it. A profile switch that swaps the open tabs out counts as closing them.
class ClosedTabCleanup {
  ClosedTabCleanup(Ref ref) {
    ref.listen<Set<String>>(
      workspaceProvider.select((w) => {for (final t in w.tabs) t.path}),
      (previous, next) {
        for (final path in previous ?? const <String>{}) {
          if (next.contains(path)) continue;
          ref.read(repoRetentionProvider).release(path);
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
