import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/domain/forge/ci_log.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/ui/workspace/commit_checks.dart';
import 'package:mergelio/ui/workspace/forge_presentation.dart';

import 'support/fake_forge.dart';

const _repo = '/r';
const _sha = 'abcdef1';
const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

final _start = DateTime.utc(2026, 12, 30, 10);
final _runs = [
  CiRun(
    id: '500',
    name: 'CI',
    state: CheckState.failure,
    webUrl: Uri.parse('https://github.com/o/r/actions/runs/500'),
    jobs: [
      CiJob(
        id: '11',
        name: 'test (ubuntu)',
        state: CheckState.failure,
        startedAt: _start,
        finishedAt: _start.add(const Duration(minutes: 3, seconds: 30)),
        webUrl: Uri.parse('https://github.com/o/r/actions/runs/500/job/11'),
        hasLog: true,
      ),
      const CiJob(
        id: '12',
        name: 'lint',
        state: CheckState.running,
        hasLog: true,
      ),
    ],
  ),
  CiRun(
    id: 'suite:9',
    name: 'Codecov',
    state: CheckState.success,
    jobs: [
      CiJob(
        id: '14',
        name: 'coverage',
        state: CheckState.success,
        webUrl: Uri.parse('https://codecov.io/x'),
      ),
    ],
  ),
];

void main() {
  late List<Uri> launched;
  late int runReads;
  late List<JobLogKey> logReads;

  Future<void> pump(
    WidgetTester tester, {
    bool forge = true,
    Future<List<CiRun>?> Function()? runs,
    Map<String, CiLogView> logs = const {},
    bool signedIn = true,
  }) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          forgeProvider.overrideWith(
            (ref, p) async => forge ? FakeForge(host: _host) : null,
          ),
          forgeHostProvider.overrideWith((ref, p) async => _host),
          forgeTokenProvider.overrideWith(
            (ref, p) async => signedIn ? const ForgeToken('t') : null,
          ),
          settingsProvider.overrideWith(
            (ref) => SettingsController(
              InMemorySettingsRepository(),
              const AppSettings(),
            ),
          ),
          commitCiRunsProvider.overrideWith((ref, key) {
            runReads++;
            return runs != null ? runs() : Future.value(_runs);
          }),
          jobLogProvider.overrideWith((ref, key) async {
            logReads.add(key);
            final log = logs[key.jobId];
            if (log == null) throw const ForgeNotVisible();
            return log;
          }),
          forgeLaunchUrlProvider.overrideWithValue((uri) async {
            launched.add(uri);
            return true;
          }),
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
  }

  setUp(() {
    launched = [];
    runReads = 0;
    logReads = [];
  });

  testWidgets('lists each run with its jobs and how long they took', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('CHECKS (3)'), findsOneWidget);
    expect(find.text('CI'), findsOneWidget);
    expect(find.text('test (ubuntu)'), findsOneWidget);
    expect(find.text('3:30'), findsOneWidget);
    expect(find.text('lint'), findsOneWidget);
    expect(find.text('Codecov'), findsOneWidget);
    expect(find.text('coverage'), findsOneWidget);
  });

  testWidgets('a repository with no forge shows no section', (tester) async {
    await pump(tester, forge: false);
    expect(find.textContaining('CHECKS'), findsNothing);
    expect(runReads, 0);
  });

  testWidgets('a commit nothing ran for says so', (tester) async {
    await pump(tester, runs: () async => const []);
    expect(find.text('No checks reported for this commit'), findsOneWidget);
  });

  testWidgets('a failed read says why', (tester) async {
    await pump(tester, runs: () async => throw const ForgeOffline('x'));
    expect(find.text('Could not reach GitHub.'), findsOneWidget);
  });

  testWidgets('a job with a log opens it in the app', (tester) async {
    await pump(
      tester,
      logs: {
        '11': CiLogView([
          CiLogLine([
            const CiLogSpan('Error: ', fg: CiLogColor.indexed(1), bold: true),
            const CiLogSpan('boom'),
          ]),
        ]),
      },
    );

    await tester.tap(find.text('test (ubuntu)'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.textContaining('boom', findRichText: true), findsOneWidget);
    expect(logReads.single, (repo: _repo, jobId: '11', active: false));
    expect(launched, isEmpty);
  });

  testWidgets('a log refused for want of a token asks to connect', (
    tester,
  ) async {
    await pump(tester, signedIn: false);
    await tester.tap(find.text('test (ubuntu)'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'GitHub shows job logs only to a connected account. '
        'Connect in Preferences → Credentials.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a log refused despite a token blames the token', (tester) async {
    await pump(tester);
    await tester.tap(find.text('test (ubuntu)'));
    await tester.pumpAndSettle();

    expect(
      find.text('This repository is not visible to the current GitHub token.'),
      findsOneWidget,
    );
  });

  testWidgets('legacy commit statuses are labelled in the app\'s language', (
    tester,
  ) async {
    await pump(
      tester,
      runs: () async => [
        const CiRun(
          id: kStatusesRunId,
          name: '',
          state: CheckState.success,
          jobs: [CiJob(id: '1', name: 'ci/jenkins', state: CheckState.success)],
        ),
      ],
    );
    expect(find.text('Commit statuses'), findsOneWidget);
  });

  testWidgets('a running GitHub job is not shown as live', (tester) async {
    await pump(tester, logs: {'12': const CiLogView([], afterFinish: true)});
    await tester.tap(find.text('lint'));
    await tester.pumpAndSettle();
    expect(find.text('Live'), findsNothing);
  });

  testWidgets('a running job is read live', (tester) async {
    await pump(tester, logs: {'12': const CiLogView([])});

    await tester.tap(find.text('lint'));
    await tester.pumpAndSettle();

    expect(logReads.single.active, isTrue);
    expect(find.text('Live'), findsOneWidget);
    expect(find.text('No output yet'), findsOneWidget);
  });

  testWidgets('a running job whose log comes later says so', (tester) async {
    await pump(tester, logs: {'12': const CiLogView([], afterFinish: true)});

    await tester.tap(find.text('lint'));
    await tester.pumpAndSettle();

    expect(
      find.text('The log appears here once the job finishes.'),
      findsOneWidget,
    );
  });

  testWidgets('a cut log says so and links the full one', (tester) async {
    await pump(
      tester,
      logs: {
        '11': CiLogView([
          CiLogLine([const CiLogSpan('tail')]),
        ], truncated: true),
      },
    );
    await tester.tap(find.text('test (ubuntu)'));
    await tester.pumpAndSettle();

    expect(find.text('Showing the end of a long log.'), findsOneWidget);
    await tester.tap(find.text('Open full log'));
    await tester.pumpAndSettle();
    expect(launched, [
      Uri.parse('https://github.com/o/r/actions/runs/500/job/11'),
    ]);
  });

  testWidgets('a job without a log opens its page instead', (tester) async {
    await pump(tester);

    await tester.tap(find.text('coverage'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
    expect(launched, [Uri.parse('https://codecov.io/x')]);
  });

  testWidgets('a run opens its page from its row', (tester) async {
    await pump(tester);
    await tester.tap(find.byTooltip('Open in browser').first);
    await tester.pumpAndSettle();
    expect(launched, [Uri.parse('https://github.com/o/r/actions/runs/500')]);
  });

  testWidgets('collapsed, the section reads nothing', (tester) async {
    await pump(tester);
    final before = runReads;

    await tester.tap(find.text('CHECKS (3)'));
    await tester.pumpAndSettle();
    expect(find.text('test (ubuntu)'), findsNothing);

    final container = ProviderScope.containerOf(
      tester.element(find.byType(CommitChecksSection)),
    );
    container.invalidate(commitCiRunsProvider);
    await tester.pumpAndSettle();
    expect(runReads, before, reason: 'read while collapsed');
  });

  testWidgets('refresh reads the runs again', (tester) async {
    await pump(tester);
    final before = runReads;

    await tester.tap(find.byTooltip('Refresh checks'));
    await tester.pumpAndSettle();

    expect(runReads, before + 1);
  });

  testWidgets('a job\'s name takes the room the row has', (tester) async {
    await pump(
      tester,
      runs: () async => [
        const CiRun(
          id: '1',
          name: 'CI',
          state: CheckState.success,
          jobs: [
            CiJob(
              id: '1',
              name: 'a job name long enough to need most of the row',
              state: CheckState.success,
              hint: 'ok',
            ),
          ],
        ),
      ],
    );
    tester.view.physicalSize = const Size(520, 900);
    await tester.pumpAndSettle();

    final name = tester.getSize(
      find.text('a job name long enough to need most of the row'),
    );
    final hint = tester.getSize(find.text('ok'));
    // The hint is short, so the name should get the rest; a spacer splitting
    // the free width three ways would leave it under half.
    expect(name.width, greaterThan(520 * 0.5));
    expect(hint.width, lessThan(name.width));
  });

  testWidgets('fits the narrowest details panel', (tester) async {
    await pump(tester);
    tester.view.physicalSize = const Size(336, 900);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
