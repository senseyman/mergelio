import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/merge_prediction.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/review.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/review/review_view.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

final _head = 'a' * 40;
final _base = 'b' * 40;

const _pr = ReviewPullRequest(
  kind: ForgeKind.github,
  number: 7,
  targetBranch: 'main',
);

PullRequestDetail _detail(PullRequestState state, {String? head}) =>
    PullRequestDetail(
      request: PullRequest(
        number: 7,
        title: 'Add the thing',
        state: state,
        author: const ForgeUser(login: 'ann'),
        sourceBranch: 'feature/x',
        targetBranch: 'main',
        headSha: head ?? _head,
      ),
    );

final _summary = ReviewSummary(
  baseSha: _base,
  headSha: _head,
  mergeBase: 'm' * 40,
  fromRev: 'm' * 40,
  counts: (behind: 0, ahead: 1),
  commits: [
    Commit(
      sha: 'c' * 40,
      message: 'Add the widget',
      author: 'Ana',
      authorEmail: 'a@e.com',
      date: DateTime(2026, 10, 1),
    ),
  ],
  commitsTruncated: false,
  files: const [],
);

class _Seen {
  int details = 0;
  int checks = 0;
  int panels = 0;
  late ProviderContainer container;
}

/// [_pump], with the commit's runs given as they are rather than as a
/// summary.
Future<_Seen> _pumpRuns(
  WidgetTester tester, {
  required FakeWritableForge forge,
  required List<CiRun> runs,
}) => _pump(tester, forge: forge, runs: runs);

Future<_Seen> _pump(
  WidgetTester tester, {
  required FakeWritableForge forge,
  List<CiRun>? runs,
  PullRequestState state = PullRequestState.open,
  String? forgeHead,
  bool writes = true,
  ChecksSummary? checks,
}) async {
  tester.view.physicalSize = const Size(1200, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final seen = _Seen();
  final container = ProviderContainer(
    overrides: [
      reviewMergeForecastProvider.overrideWith((ref, k) async => null),
      reviewSummaryProvider.overrideWith((ref, t) async => _summary),
      reviewFileDiffProvider.overrideWith((ref, k) async => null),
      reviewPrQueryProvider.overrideWith((ref, t) async => null),
      forgeHostProvider.overrideWith((ref, p) async => _host),
      forgeProvider.overrideWith((ref, p) async => forge),
      pullRequestDetailProvider.overrideWith((ref, k) async {
        seen.details++;
        return _detail(state, head: forgeHead);
      }),
      commitCiRunsProvider.overrideWith((ref, k) async {
        seen.checks++;
        return runs ?? runsFromSummary(checks);
      }),
      pullRequestPanelProvider.overrideWith((ref, p) async {
        seen.panels++;
        return const ForgePanel();
      }),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          AppSettings(forgeWritesEnabled: writes),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  // Something on screen lists requests, as the sidebar does.
  final panel = container.listen(pullRequestPanelProvider('/repo'), (_, _) {});
  addTearDown(panel.close);
  container.read(reviewTargetProvider.notifier).state = ReviewTarget(
    repoPath: '/repo',
    base: _base,
    head: _head,
    pullRequest: _pr,
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData(extensions: [AppTokens.dark()]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReviewView()),
      ),
    ),
  );
  await tester.pumpAndSettle();
  seen.container = container;
  return seen;
}

FakeWritableForge _forge() => FakeWritableForge(host: _host);

Future<void> _drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 10));

bool _enabled(WidgetTester tester, String label) =>
    tester
        .widget<ButtonStyleButton>(
          find.ancestor(
            of: find.text(label),
            matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
          ),
        )
        .onPressed !=
    null;

final _failing = ChecksSummary.from(const [
  CheckRun(name: 'build', state: CheckState.success),
  CheckRun(name: 'lint', state: CheckState.failure),
]);

void main() {
  group('which actions show', () {
    testWidgets('an open request can be merged or closed', (tester) async {
      await _pump(tester, forge: _forge());

      expect(find.text('Merge…'), findsOneWidget);
      expect(find.text('Close'), findsOneWidget);
      expect(find.text('Reopen'), findsNothing);
    });

    testWidgets('a draft can be closed, not merged', (tester) async {
      await _pump(tester, forge: _forge(), state: PullRequestState.draft);

      expect(find.text('Merge…'), findsNothing);
      expect(find.text('Close'), findsOneWidget);
    });

    testWidgets('a closed request can only be reopened', (tester) async {
      await _pump(tester, forge: _forge(), state: PullRequestState.closed);

      expect(find.text('Merge…'), findsNothing);
      expect(find.text('Close'), findsNothing);
      expect(find.text('Reopen'), findsOneWidget);
    });

    testWidgets('a merged request offers nothing', (tester) async {
      await _pump(tester, forge: _forge(), state: PullRequestState.merged);

      expect(find.text('Merge…'), findsNothing);
      expect(find.text('Close'), findsNothing);
      expect(find.text('Reopen'), findsNothing);
    });

    testWidgets('switched off, they show disabled and ask nothing', (
      tester,
    ) async {
      final forge = _forge();
      await _pump(tester, forge: forge, writes: false);

      expect(_enabled(tester, 'Merge…'), isFalse);
      expect(_enabled(tester, 'Close'), isFalse);
      expect(forge.writeAccessCalls, 0);
    });

    testWidgets('a request pushed to since the review opened cannot be '
        'merged from it', (tester) async {
      await _pump(tester, forge: _forge(), forgeHead: 'f' * 40);

      expect(_enabled(tester, 'Merge…'), isFalse);
      expect(_enabled(tester, 'Close'), isTrue);
    });
  });

  group('merge', () {
    testWidgets('confirms with the methods allowed, then merges the '
        'reviewed head and reads the request again', (tester) async {
      final forge = _forge()
        ..methods = const {MergeMethod.squash, MergeMethod.rebase};
      final seen = await _pump(tester, forge: forge);
      final details = seen.details;
      final panels = seen.panels;

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();

      expect(find.text('Merge #7 into main?'), findsOneWidget);
      expect(find.text('Create a merge commit'), findsNothing);
      expect(find.text('Squash and merge'), findsOneWidget);
      expect(find.text('Rebase and merge'), findsOneWidget);
      expect(find.textContaining('Mergelio commits nothing'), findsOneWidget);
      expect(forge.merges, isEmpty);

      await tester.tap(find.text('Rebase and merge'));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Merge'));
      await tester.pumpAndSettle();

      expect(forge.merges, [(7, MergeMethod.rebase, _head)]);
      expect(seen.details, greaterThan(details));
      expect(seen.panels, greaterThan(panels));
      expect(seen.container.read(toastProvider).last.title, 'Merged');
      await _drainToasts(tester);
    });

    testWidgets('the first allowed method is chosen to start with', (
      tester,
    ) async {
      final forge = _forge()
        ..methods = const {MergeMethod.squash, MergeMethod.rebase};
      await _pump(tester, forge: forge);

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Merge'));
      await tester.pumpAndSettle();

      expect(forge.merges.single.$2, MergeMethod.squash);
      await _drainToasts(tester);
    });

    testWidgets('confirms even with destructive confirmations off', (
      tester,
    ) async {
      final forge = _forge();
      final seen = await _pump(tester, forge: forge);
      seen.container
          .read(settingsProvider.notifier)
          .setConfirmDestructive(false);
      await tester.pump();

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();

      expect(find.text('Merge #7 into main?'), findsOneWidget);
      expect(forge.merges, isEmpty);
    });

    testWidgets('cancelling merges nothing', (tester) async {
      final forge = _forge();
      await _pump(tester, forge: forge);

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(forge.merges, isEmpty);
      expect(find.text('Merge #7 into main?'), findsNothing);
    });

    testWidgets('a refusal says why and changes nothing on screen', (
      tester,
    ) async {
      final forge = _forge()
        ..writeError = const ForgeRejected(
          405,
          'Pull Request is not mergeable',
        );
      final seen = await _pump(tester, forge: forge);
      final details = seen.details;

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Merge'));
      await tester.pumpAndSettle();

      final toast = seen.container.read(toastProvider).last;
      expect(toast.kind, ToastKind.error);
      expect(toast.description, contains('not mergeable'));
      expect(seen.details, details);
      expect(_enabled(tester, 'Merge…'), isTrue);
      await _drainToasts(tester);
    });

    testWidgets('a repository allowing no method says so, with no dialog', (
      tester,
    ) async {
      final forge = _forge()..methods = const {};
      final seen = await _pump(tester, forge: forge);

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();

      expect(find.text('Merge #7 into main?'), findsNothing);
      expect(
        seen.container.read(toastProvider).last.title,
        contains('no merge method'),
      );
      await _drainToasts(tester);
    });

    testWidgets('nothing can be sent twice while a merge is under way', (
      tester,
    ) async {
      final forge = _forge()..writeGate = Completer<void>();
      await _pump(tester, forge: forge);

      await tester.tap(find.text('Merge…'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Merge'));
      await tester.pump();

      expect(_enabled(tester, 'Merge…'), isFalse);
      expect(_enabled(tester, 'Close'), isFalse);

      forge.writeGate!.complete();
      await tester.pumpAndSettle();
      await _drainToasts(tester);
    });
  });

  group('close and reopen', () {
    testWidgets('close needs no confirmation and reads the request again', (
      tester,
    ) async {
      final forge = _forge();
      final seen = await _pump(tester, forge: forge);
      final details = seen.details;

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      expect(forge.openChanges, [(7, false)]);
      expect(seen.details, greaterThan(details));
      expect(seen.container.read(toastProvider).last.title, 'Closed');
      await _drainToasts(tester);
    });

    testWidgets('reopen', (tester) async {
      final forge = _forge();
      await _pump(tester, forge: forge, state: PullRequestState.closed);

      await tester.tap(find.text('Reopen'));
      await tester.pumpAndSettle();

      expect(forge.openChanges, [(7, true)]);
      await _drainToasts(tester);
    });
  });

  group('re-run failed checks', () {
    testWidgets('offered only when a check failed', (tester) async {
      await _pump(
        tester,
        forge: _forge(),
        checks: ChecksSummary.from(const [
          CheckRun(name: 'build', state: CheckState.success),
          CheckRun(name: 'docs', state: CheckState.cancelled),
        ]),
      );
      expect(find.byTooltip('Re-run failed'), findsNothing);
    });

    testWidgets('not offered when only an outside app\'s check failed', (
      tester,
    ) async {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      await _pumpRuns(
        tester,
        forge: _forge(),
        runs: const [
          CiRun(
            id: 'suite:9',
            name: 'Codecov',
            state: CheckState.failure,
            jobs: [CiJob(id: '9', name: 'coverage', state: CheckState.failure)],
          ),
        ],
      );
      expect(find.text('coverage'), findsOneWidget);
      expect(find.byTooltip('Re-run failed'), findsNothing);
    });

    testWidgets('re-runs on the reviewed head and reads CI again', (
      tester,
    ) async {
      final forge = _forge()
        ..rerunResult = const RerunResult(started: 2, refused: 0);
      final seen = await _pump(tester, forge: forge, checks: _failing);
      final checks = seen.checks;

      await tester.tap(find.byTooltip('Re-run failed'));
      await tester.pumpAndSettle();

      expect(forge.reruns, [_head]);
      expect(seen.checks, greaterThan(checks));
      // The commit's own checks, kept from an earlier look, follow too.
      expect(
        ciRestartedRecently(seen.container, (repo: '/repo', sha: _head)),
        isTrue,
      );
      expect(
        seen.container.read(toastProvider).last.title,
        'Re-running 2 failed runs',
      );
      await _drainToasts(tester);
    });

    testWidgets('the jobs stay listed after a re-run', (tester) async {
      final forge = _forge()
        ..rerunResult = const RerunResult(started: 1, refused: 0);
      await _pump(tester, forge: forge, checks: _failing);
      expect(find.text('lint'), findsOneWidget);

      await tester.tap(find.byTooltip('Re-run failed'));
      await tester.pumpAndSettle();

      expect(find.text('build'), findsOneWidget);
      expect(find.text('lint'), findsOneWidget);
      await _drainToasts(tester);
    });

    testWidgets('says when nothing could be re-run', (tester) async {
      final forge = _forge()
        ..rerunResult = const RerunResult(started: 0, refused: 0);
      final seen = await _pump(tester, forge: forge, checks: _failing);

      await tester.tap(find.byTooltip('Re-run failed'));
      await tester.pumpAndSettle();

      expect(
        seen.container.read(toastProvider).last.title,
        'No failed run here that GitHub can re-run',
      );
      await _drainToasts(tester);
    });

    testWidgets('disabled while writes are off', (tester) async {
      await _pump(tester, forge: _forge(), checks: _failing, writes: false);

      final button = tester.widget<IconButton>(
        find.ancestor(
          of: find.byIcon(Icons.replay),
          matching: find.byType(IconButton),
        ),
      );
      expect(button.onPressed, isNull);
    });
  });

  for (final width in [336.0, 800.0]) {
    testWidgets('the actions fit at $width px', (tester) async {
      await _pump(tester, forge: _forge(), checks: _failing);
      tester.view.physicalSize = Size(width, 2000);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('closing the review while a merge is under way does not '
      'fail once the forge answers', (tester) async {
    final forge = _forge()..writeGate = Completer<void>();
    final seen = await _pump(tester, forge: forge);

    await tester.tap(find.text('Merge…'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Merge'));
    await tester.pump();
    seen.container.read(reviewTargetProvider.notifier).state = null;
    await tester.pumpAndSettle();

    forge.writeGate!.complete();
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(forge.merges, hasLength(1));
    expect(seen.container.read(toastProvider).last.title, 'Merged');
    await _drainToasts(tester);
  });

  testWidgets('a re-run some of which were refused says so', (tester) async {
    final forge = _forge()
      ..rerunResult = const RerunResult(started: 2, refused: 1);
    final seen = await _pump(tester, forge: forge, checks: _failing);

    await tester.tap(find.byTooltip('Re-run failed'));
    await tester.pumpAndSettle();

    expect(
      seen.container.read(toastProvider).last.title,
      'Re-running 2 failed runs · 1 could not be re-run',
    );
    await _drainToasts(tester);
  });

  testWidgets('an unexpected failure reading merge methods still says so', (
    tester,
  ) async {
    final forge = _forge()..methodsError = StateError('boom');
    final seen = await _pump(tester, forge: forge);

    await tester.tap(find.text('Merge…'));
    await tester.pumpAndSettle();

    expect(seen.container.read(toastProvider).last.kind, ToastKind.error);
    expect(find.text('Merge #7 into main?'), findsNothing);
    expect(_enabled(tester, 'Merge…'), isTrue);
    await _drainToasts(tester);
  });
}
