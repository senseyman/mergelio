import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/workspace/commit_checks.dart';

import 'support/fake_forge.dart';

const _repo = '/r';
const _sha = '0123456789abcdef0123456789abcdef01234567';
const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

List<CiRun> _runs({
  CheckState test = CheckState.failure,
  String testId = '11',
}) => [
  CiRun(
    id: '500',
    name: 'CI',
    state: test,
    jobs: [
      CiJob(id: testId, name: 'test', state: test, hasLog: true),
      const CiJob(
        id: '12',
        name: 'lint',
        state: CheckState.success,
        hasLog: true,
      ),
    ],
  ),
  const CiRun(
    id: 'suite:9',
    name: 'Codecov',
    state: CheckState.failure,
    jobs: [CiJob(id: '14', name: 'coverage', state: CheckState.failure)],
  ),
];

void main() {
  late FakeWritableForge forge;
  late List<CiRun> current;
  late int runReads;

  Future<ProviderContainer> pump(
    WidgetTester tester, {
    bool writes = true,
  }) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          forgeProvider.overrideWith((ref, p) async => forge),
          forgeHostProvider.overrideWith((ref, p) async => _host),
          forgeTokenProvider.overrideWith((ref, p) async => null),
          commitCiRunsProvider.overrideWith((ref, key) async {
            runReads++;
            return current;
          }),
          jobLogProvider.overrideWith((ref, key) async => const CiLogView([])),
          settingsProvider.overrideWith(
            (ref) => SettingsController(
              InMemorySettingsRepository(),
              AppSettings(forgeWritesEnabled: writes),
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: [AppTokens.dark()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: SingleChildScrollView(
              child: CommitChecksSection(repoPath: _repo, sha: _sha),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(CommitChecksSection)),
    );
  }

  List<String> toasts(ProviderContainer c) => [
    for (final t in c.read(toastProvider)) t.title,
  ];

  setUp(() {
    forge = FakeWritableForge(host: _host);
    current = _runs();
    runReads = 0;
  });

  group('re-run failed', () {
    testWidgets('restarts the commit\'s failed runs and reads them again', (
      tester,
    ) async {
      final c = await pump(tester);
      final before = runReads;

      await tester.tap(find.byTooltip('Re-run failed'));
      await tester.pumpAndSettle();

      expect(forge.reruns, [_sha]);
      expect(toasts(c), contains('Re-running 1 failed run'));
      expect(runReads, before + 1);
    });

    testWidgets('is not offered when nothing of its own CI failed', (
      tester,
    ) async {
      current = _runs(test: CheckState.success);
      await pump(tester);
      // Codecov failed, but an outside app's check cannot be restarted here.
      expect(find.byTooltip('Re-run failed'), findsNothing);
    });

    testWidgets('with writes off it is shown, disabled, saying why', (
      tester,
    ) async {
      await pump(tester, writes: false);
      final button = tester.widget<IconButton>(
        find.ancestor(
          of: find.byIcon(Icons.replay),
          matching: find.byType(IconButton),
        ),
      );
      expect(button.onPressed, isNull);
      expect(find.byTooltip('Re-run failed'), findsNothing);
      expect(forge.reruns, isEmpty);
    });

    testWidgets('a refusal says so and changes nothing', (tester) async {
      forge.writeError = const ForgeForbidden();
      final c = await pump(tester);

      await tester.tap(find.byTooltip('Re-run failed'));
      await tester.pumpAndSettle();

      expect(forge.reruns, isEmpty);
      expect(c.read(toastProvider).last.kind, ToastKind.error);
    });
  });

  group('re-run job', () {
    Future<void> openLog(WidgetTester tester, String job) async {
      await tester.tap(find.text(job));
      await tester.pumpAndSettle();
    }

    testWidgets('restarts the job shown in the log', (tester) async {
      final c = await pump(tester);
      await openLog(tester, 'test');

      await tester.tap(find.byTooltip('Re-run job'));
      await tester.pumpAndSettle();

      expect(forge.jobReruns, ['11']);
      expect(toasts(c), contains('Re-running test'));
    });

    testWidgets('a passed job can be run again too', (tester) async {
      await pump(tester);
      await openLog(tester, 'lint');
      await tester.tap(find.byTooltip('Re-run job'));
      await tester.pumpAndSettle();
      expect(forge.jobReruns, ['12']);
    });

    testWidgets('a running job is not offered a re-run', (tester) async {
      current = _runs(test: CheckState.running);
      await pump(tester);
      await openLog(tester, 'test');
      expect(find.byTooltip('Re-run job'), findsNothing);
    });

    testWidgets('the log follows the job\'s new attempt', (tester) async {
      final c = await pump(tester);
      await openLog(tester, 'test');

      // A re-run gives the job a new id, and the old one is no longer listed.
      current = _runs(test: CheckState.running, testId: '21');
      await tester.tap(find.byTooltip('Re-run job'));
      await tester.pumpAndSettle();

      expect(find.text('Live'), findsOneWidget);
      expect(find.byTooltip('Re-run job'), findsNothing);
      expect(toasts(c), contains('Re-running test'));
    });

    testWidgets('the new attempt is found under a run that changed key', (
      tester,
    ) async {
      await pump(tester);
      await openLog(tester, 'test');

      // The re-run's check runs landed in a new check suite: the job is in a
      // run with another id, but its name is still unique.
      current = [
        const CiRun(
          id: 'suite:77',
          name: 'CI',
          state: CheckState.running,
          jobs: [
            CiJob(
              id: '21',
              name: 'test',
              state: CheckState.running,
              hasLog: true,
            ),
          ],
        ),
      ];
      await tester.tap(find.byTooltip('Re-run job'));
      await tester.pumpAndSettle();

      expect(find.text('Live'), findsOneWidget);
    });

    testWidgets('a name shared by two runs is not guessed at', (tester) async {
      await pump(tester);
      await openLog(tester, 'test');

      current = [
        for (final id in ['suite:1', 'suite:2'])
          CiRun(
            id: id,
            name: id,
            state: CheckState.running,
            jobs: [
              CiJob(
                id: '$id-t',
                name: 'test',
                state: CheckState.running,
                hasLog: true,
              ),
            ],
          ),
      ];
      await tester.tap(find.byTooltip('Re-run job'));
      await tester.pumpAndSettle();

      expect(find.text('Live'), findsNothing);
    });

    testWidgets('a restart is noted so the runs keep being read', (
      tester,
    ) async {
      final c = await pump(tester);
      await openLog(tester, 'test');
      await tester.tap(find.byTooltip('Re-run job'));
      await tester.pumpAndSettle();
      expect(ciRestartedRecently(c, (repo: _repo, sha: _sha)), isTrue);
    });

    testWidgets('with writes off it is disabled, saying why', (tester) async {
      await pump(tester, writes: false);
      await openLog(tester, 'test');
      expect(find.byTooltip('Re-run job'), findsNothing);
      expect(
        find.byTooltip(
          'Actions on the forge are off. Turn them on in Preferences → '
          'Credentials to comment and review here.',
        ),
        findsWidgets,
      );
    });
  });

  test('which jobs can be re-run', () {
    CiJob job(CheckState s, {bool log = true}) =>
        CiJob(id: '1', name: 'j', state: s, hasLog: log);
    expect(job(CheckState.failure).rerunnable, isTrue);
    expect(job(CheckState.success).rerunnable, isTrue);
    expect(job(CheckState.cancelled).rerunnable, isTrue);
    expect(job(CheckState.running).rerunnable, isFalse);
    expect(job(CheckState.queued).rerunnable, isFalse);
    expect(job(CheckState.skipped).rerunnable, isFalse);
    expect(job(CheckState.failure, log: false).rerunnable, isFalse);
  });
}
