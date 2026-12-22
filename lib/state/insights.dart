import 'dart:isolate';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/git/git_providers.dart';
import '../domain/git/git_service.dart';
import '../domain/git/insights.dart';
import 'op_clock.dart';

/// The last history read for each repository, kept for as long as HEAD stays
/// on the commit it was read from. Walking the whole history with per-file
/// stats is the slow part, so reopening the panel should not repeat it.
class InsightLogCache {
  /// How many repositories keep their history: each can hold tens of
  /// thousands of commits with their files.
  final int capacity;
  InsightLogCache({this.capacity = 3});

  // Insertion order is recency: a hit or a store moves the entry last.
  final _byRepo = <String, InsightLog>{};

  InsightLog? lookup(String repo, String head) {
    final hit = _byRepo.remove(repo);
    if (hit == null) return null;
    _byRepo[repo] = hit;
    return hit.head == head ? hit : null;
  }

  void store(String repo, InsightLog log) {
    _byRepo.remove(repo);
    _byRepo[repo] = log;
    while (_byRepo.length > capacity) {
      _byRepo.remove(_byRepo.keys.first);
    }
  }
}

final insightLogCacheProvider = Provider<InsightLogCache>(
  (_) => InsightLogCache(),
);

/// The history of [repo] the insights are drawn from, served from
/// [insightLogCacheProvider] while HEAD has not moved. The walk is killed
/// when nobody is waiting for it any more.
final insightLogProvider = FutureProvider.family
    .autoDispose<InsightLog, String>((ref, repo) async {
      final reader = InsightsReader(ref.watch(gitServiceProvider), repo);
      final head = await reader.head();
      if (head == null) return InsightLog.empty;
      final cache = ref.read(insightLogCacheProvider);
      final hit = cache.lookup(repo, head);
      if (hit != null) return hit;
      final cancel = GitCancel();
      ref.onDispose(cancel.cancel);
      final log = await reader.load(head, cancel: cancel);
      cache.store(repo, log);
      return log;
    });

typedef InsightKey = ({String repo, InsightPeriod period, String? author});

/// What the panel shows for one period and author, folded off the UI isolate.
final insightSummaryProvider = FutureProvider.family
    .autoDispose<InsightSummary, InsightKey>((ref, key) async {
      final log = await ref.watch(insightLogProvider(key.repo).future);
      final now = ref.read(opClockProvider)();
      final since = key.period.since(now);
      final commits = log.commits;
      final author = key.author;
      return Isolate.run(
        () =>
            summarizeInsights(commits, since: since, author: author, now: now),
      );
    });
