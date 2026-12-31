import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/domain/git/merge_prediction.dart';
import 'package:mergelio/state/merge_prediction.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/state/workspace.dart';
import 'package:mergelio/ui/shell/app_bottom_bar.dart';

class _FakeGit implements GitService {
  final List<List<String>> calls = [];
  final bool hasRemote;
  _FakeGit({this.hasRemote = true});

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    calls.add(args);
    final out = switch (args.first) {
      'remote' when args.length == 1 => hasRemote ? 'origin\n' : '',
      'notes' when args.contains('get-ref') => 'refs/notes/commits\n',
      'for-each-ref' => 'main\t*\t\n',
      _ => '',
    };
    return GitResult(0, out, '');
  }

  @override
  Future<String> version() async => 'git version 2';
  @override
  Future<bool> isRepository(String path) async => true;
}

Future<ProviderContainer> _pump(
  WidgetTester tester,
  _FakeGit git, {
  AppSettings settings = const AppSettings(),
  MergeForecast forecast = const MergeForecast(),
  RepoData? data,
}) async {
  final widget = ProviderScope(
    overrides: [
      if (data != null)
        repoDataProvider('/r').overrideWith((ref) async => data),
      mergeForecastProvider('/r').overrideWith((ref) async => forecast),
      pullForecastProvider('/r').overrideWith((ref) async => forecast),
      gitServiceProvider.overrideWithValue(git),
      settingsProvider.overrideWith(
        (ref) => SettingsController(InMemorySettingsRepository(), settings),
      ),
    ],
    child: MaterialApp(
      theme: ThemeData(extensions: [AppTokens.dark()]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: Align(child: AppBottomBar())),
    ),
  );
  await tester.pumpWidget(widget);
  final container = ProviderScope.containerOf(
    tester.element(find.byType(AppBottomBar)),
  );
  container.read(workspaceProvider.notifier).openRepo('/r');
  await tester.pumpAndSettle();
  return container;
}

/// A branch diverged from its upstream, as the pull warning needs.
const _diverged = RepoData(
  remotes: ['origin'],
  branches: [
    Branch(
      name: 'main',
      current: true,
      tip: 'a1',
      upstream: 'origin/main',
      ahead: 1,
      behind: 1,
    ),
  ],
  remoteBranches: [RemoteBranch(remote: 'origin', branch: 'main', tip: 'u9')],
);

MergeForecast _pullForecast(List<String> conflicts) => MergeForecast(
  into: 'main',
  intoTip: 'a1',
  upstreamTip: 'u9',
  pull: MergePrediction(conflicts: conflicts),
);

void main() {
  testWidgets('a pull that would conflict warns before it starts', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeGit(),
      data: _diverged,
      forecast: _pullForecast(['a.txt', 'b.txt']),
    );

    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    expect(
      find.byTooltip('Pulling would conflict in 2 files:\na.txt\nb.txt'),
      findsOneWidget,
    );
  });

  testWidgets('hovering anywhere on the Pull button explains the warning', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeGit(),
      data: _diverged,
      forecast: _pullForecast(['a.txt']),
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await gesture.moveTo(tester.getCenter(find.text('Pull')));
    await tester.pump(const Duration(seconds: 2));

    expect(
      find.text('Pulling would conflict in 1 file:\na.txt'),
      findsOneWidget,
    );
    await gesture.moveTo(Offset.zero);
    await tester.pumpAndSettle();
  });

  testWidgets('the warning widens the Pull button by an icon only', (
    tester,
  ) async {
    // The test font draws every glyph a full em wide, so the bar's own fit is
    // not measurable here; what the warning costs is.
    tester.view.physicalSize = const Size(1400, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    double pullWidth() => tester
        .getSize(
          find
              .ancestor(of: find.text('Pull'), matching: find.byType(InkWell))
              .first,
        )
        .width;

    await _pump(tester, _FakeGit(), data: _diverged);
    final plain = pullWidth();
    await tester.pumpWidget(const SizedBox());
    await _pump(
      tester,
      _FakeGit(),
      data: _diverged,
      forecast: _pullForecast(['a.txt']),
    );

    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    expect(pullWidth() - plain, inInclusiveRange(1, 20));
  });

  testWidgets('a warning worked out before the upstream moved is not shown', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeGit(),
      data: _diverged,
      forecast: MergeForecast(
        into: 'main',
        intoTip: 'a1',
        upstreamTip: 'old',
        pull: const MergePrediction(conflicts: ['a.txt']),
      ),
    );
    expect(find.byIcon(Icons.warning_amber_rounded), findsNothing);
  });

  testWidgets('a pull that merges cleanly shows no warning', (tester) async {
    await _pump(
      tester,
      _FakeGit(),
      data: _diverged,
      forecast: _pullForecast(const []),
    );
    expect(find.byIcon(Icons.warning_amber_rounded), findsNothing);
  });

  testWidgets('Fetch menu runs git fetch for the chosen remote', (
    tester,
  ) async {
    final git = _FakeGit();
    await _pump(tester, git);

    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fetch origin'));
    await tester.pumpAndSettle();

    expect(
      git.calls.any((c) => c.first == 'fetch' && c.contains('origin')),
      isTrue,
    );
  });

  testWidgets('force-push asks for confirmation before pushing', (
    tester,
  ) async {
    final git = _FakeGit();
    await _pump(tester, git);

    await tester.tap(find.text('Push'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Force-push (with lease)'));
    await tester.pumpAndSettle();

    // Confirm dialog is up; nothing pushed yet.
    expect(find.text('Force-push?'), findsOneWidget);
    expect(git.calls.any((c) => c.first == 'push'), isFalse);

    await tester.tap(find.widgetWithText(FilledButton, 'Force-push'));
    await tester.pumpAndSettle();
    expect(
      git.calls.any(
        (c) => c.first == 'push' && c.contains('--force-with-lease'),
      ),
      isTrue,
    );
  });

  testWidgets('with no remote the buttons are disabled and warn', (
    tester,
  ) async {
    final git = _FakeGit(hasRemote: false);
    final container = await _pump(tester, git);

    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();

    // No menu opened; a warning toast explains why.
    expect(find.text('Fetch origin'), findsNothing);
    expect(
      container.read(toastProvider).any((t) => t.kind == ToastKind.warning),
      isTrue,
    );
    expect(git.calls.any((c) => c.first == 'fetch'), isFalse);
  });

  testWidgets('Pull menu offers a fast-forward-only pull', (tester) async {
    final git = _FakeGit();
    await _pump(tester, git);

    await tester.tap(find.text('Pull'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pull (fast-forward only)'));
    await tester.pumpAndSettle();

    final pull = git.calls.firstWhere((c) => c.first == 'pull');
    expect(pull, contains('--ff-only'));
  });

  testWidgets('Pull autostashes while the preference is on', (tester) async {
    final git = _FakeGit();
    await _pump(tester, git);

    await tester.tap(find.text('Pull'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pull (rebase)'));
    await tester.pumpAndSettle();

    final pull = git.calls.firstWhere((c) => c.first == 'pull');
    expect(pull, containsAll(['--rebase', '--autostash']));
  });

  testWidgets('Pull leaves a dirty tree alone with autostash off', (
    tester,
  ) async {
    final git = _FakeGit();
    await _pump(tester, git, settings: const AppSettings(pullAutostash: false));

    await tester.tap(find.text('Pull'));
    await tester.pumpAndSettle();
    // The plain "Pull" item, below the button that carries the same label.
    await tester.tap(find.text('Pull').last);
    await tester.pumpAndSettle();

    final pull = git.calls.firstWhere((c) => c.first == 'pull');
    expect(pull, isNot(contains('--autostash')));
  });

  testWidgets('the plain Pull follows the rebase strategy preference', (
    tester,
  ) async {
    final git = _FakeGit();
    await _pump(
      tester,
      git,
      settings: const AppSettings(pullStrategy: 'rebase'),
    );

    await tester.tap(find.text('Pull'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pull').last);
    await tester.pumpAndSettle();

    expect(
      git.calls.firstWhere((c) => c.first == 'pull'),
      contains('--rebase'),
    );
  });

  testWidgets('the other strategy stays one click away', (tester) async {
    final git = _FakeGit();
    await _pump(
      tester,
      git,
      settings: const AppSettings(pullStrategy: 'rebase'),
    );

    await tester.tap(find.text('Pull'));
    await tester.pumpAndSettle();
    // Preference is rebase, so the explicit escape hatch is a merge pull.
    await tester.tap(find.text('Pull (merge)'));
    await tester.pumpAndSettle();

    final pull = git.calls.firstWhere((c) => c.first == 'pull');
    expect(pull, isNot(contains('--rebase')));
  });

  testWidgets('pulling every remote follows the preference too', (
    tester,
  ) async {
    final git = _FakeGit();
    await _pump(
      tester,
      git,
      settings: const AppSettings(pullStrategy: 'rebase'),
    );

    await tester.tap(find.text('Pull'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pull (all remotes)'));
    await tester.pumpAndSettle();

    expect(
      git.calls.firstWhere((c) => c.first == 'pull'),
      contains('--rebase'),
    );
  });

  bool fetchedNotes(_FakeGit git) => git.calls.any(
    (c) =>
        c.first == 'fetch' &&
        c.contains('+refs/notes/*:refs/mergelio/notes/origin/*'),
  );

  testWidgets('Fetch menu fetches notes on their own', (tester) async {
    final git = _FakeGit();
    await _pump(tester, git);

    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fetch notes from origin'));
    await tester.pumpAndSettle();

    expect(fetchedNotes(git), isTrue);
  });

  testWidgets('a plain fetch leaves notes alone by default', (tester) async {
    final git = _FakeGit();
    await _pump(tester, git);

    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fetch origin'));
    await tester.pumpAndSettle();

    expect(git.calls.any((c) => c.first == 'fetch'), isTrue);
    expect(fetchedNotes(git), isFalse);
  });

  testWidgets('the Fetch menu switches notes on for every fetch', (
    tester,
  ) async {
    final git = _FakeGit();
    final c = await _pump(tester, git);

    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();
    final toggle = find.ancestor(
      of: find.text('Fetch notes with every fetch'),
      matching: find.byWidgetPredicate((w) => w is CheckedPopupMenuItem),
    );
    expect(toggle, findsOneWidget);
    expect((tester.widget(toggle) as CheckedPopupMenuItem).checked, isFalse);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(c.read(settingsProvider).fetchNotesWithFetch, isTrue);

    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();
    expect((tester.widget(toggle) as CheckedPopupMenuItem).checked, isTrue);
    await tester.tap(find.text('Fetch origin'));
    await tester.pumpAndSettle();
    expect(fetchedNotes(git), isTrue);

    // A second tick switches it back off.
    await tester.tap(find.text('Fetch'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fetch notes with every fetch'));
    await tester.pumpAndSettle();
    expect(c.read(settingsProvider).fetchNotesWithFetch, isFalse);
  });
}
