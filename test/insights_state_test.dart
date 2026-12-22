import 'dart:async';
import 'dart:isolate';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/insights.dart';
import 'package:mergelio/state/insights.dart';

/// Answers rev-parse with [head] and log with one commit per call, counting
/// the log walks.
class _FakeGit implements GitService {
  String? head = 'a' * 40;

  /// Not sendable, so a fold closure that captured this service — or the
  /// provider ref reaching it — fails here as it would in the app.
  final port = ReceivePort();
  int walks = 0;

  /// When set, a log walk waits on it.
  Completer<void>? hold;
  final cancels = <GitCancel?>[];

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    if (args.first == 'rev-parse') {
      return head == null
          ? const GitResult(1, '', '')
          : GitResult(0, '$head\n', '');
    }
    if (args.first == 'log') {
      walks++;
      cancels.add(cancel);
      await hold?.future;
      final secs = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      return GitResult(
        0,
        '\x1e${args.last}\x1fAnn\x1fann@x.io\x1f$secs\x00\n2\t1\tf\x00',
        '',
      );
    }
    return const GitResult(0, '', '');
  }

  @override
  Future<String> version() async => 'git version 2.55.0';
  @override
  Future<bool> isRepository(String path) async => true;
}

void main() {
  late _FakeGit git;
  late ProviderContainer container;

  setUp(() {
    git = _FakeGit();
    container = ProviderContainer(
      overrides: [gitServiceProvider.overrideWithValue(git)],
    );
    addTearDown(container.dispose);
    addTearDown(git.port.close);
  });

  Future<InsightLog> read() async {
    final sub = container.listen(insightLogProvider('/repo'), (_, _) {});
    try {
      return await container.read(insightLogProvider('/repo').future);
    } finally {
      sub.close();
      // Let autoDispose drop the provider, as closing the panel would.
      await Future<void>.delayed(Duration.zero);
    }
  }

  test('the history is read once per HEAD', () async {
    final first = await read();
    final again = await read();
    expect(git.walks, 1);
    expect(again, same(first));
    expect(git.cancels.single, isNotNull);
  });

  test('a moved HEAD reads the history again', () async {
    await read();
    git.head = 'b' * 40;
    final log = await read();
    expect(git.walks, 2);
    expect(log.head, 'b' * 40);
  });

  test('each repository keeps its own entry', () async {
    await read();
    final sub = container.listen(insightLogProvider('/other'), (_, _) {});
    addTearDown(sub.close);
    await container.read(insightLogProvider('/other').future);
    await read();
    expect(git.walks, 2);
  });

  test('closing the panel mid-walk kills the walk', () async {
    git.hold = Completer<void>();
    final sub = container.listen(insightLogProvider('/repo'), (_, _) {});
    await pumpEventQueue();
    expect(git.cancels.single!.isCancelled, isFalse);
    sub.close();
    await pumpEventQueue();
    expect(git.cancels.single!.isCancelled, isTrue);
    git.hold!.complete();
  });

  test('only the last few repositories stay cached', () {
    final cache = InsightLogCache(capacity: 2);
    InsightLog log(String head) =>
        InsightLog(head: head, commits: const [], truncated: false);
    cache.store('/a', log('1'));
    cache.store('/b', log('1'));
    expect(cache.lookup('/a', '1'), isNotNull); // now the most recent
    cache.store('/c', log('1'));
    expect(cache.lookup('/b', '1'), isNull);
    expect(cache.lookup('/a', '1'), isNotNull);
    expect(cache.lookup('/c', '1'), isNotNull);
  });

  test('a repository with no commits is the empty log, no walk', () async {
    git.head = null;
    final log = await read();
    expect(log.commits, isEmpty);
    expect(git.walks, 0);
  });

  test('the summary folds the log for the asked period and author', () async {
    final key = (
      repo: '/repo',
      period: InsightPeriod.month,
      author: null as String?,
    );
    final sub = container.listen(insightSummaryProvider(key), (_, _) {});
    addTearDown(sub.close);
    final s = await container.read(insightSummaryProvider(key).future);
    expect(s.commits, 1);
    expect(s.added, 2);
    expect(s.contributors.single.name, 'Ann');

    final other = (repo: '/repo', period: InsightPeriod.month, author: 'x');
    final sub2 = container.listen(insightSummaryProvider(other), (_, _) {});
    addTearDown(sub2.close);
    final none = await container.read(insightSummaryProvider(other).future);
    expect(none.commits, 0);
    expect(git.walks, 1);
  });
}
