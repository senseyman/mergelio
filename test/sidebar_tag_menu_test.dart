import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/graph_selection.dart';
import 'package:mergelio/state/lfs.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/state/workspace.dart';
import 'package:mergelio/ui/workspace/repo_sidebar.dart';

/// Answers every git call without touching the host, recording argv and stdin.
class _FakeGit implements GitService {
  final List<List<String>> calls = [];
  final List<String?> stdins = [];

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
    stdins.add(stdin);
    final out = switch (args.first) {
      'rev-parse' when args.contains('--abbrev-ref') => 'main\n',
      'rev-parse' => 'c0ffee\n',
      'for-each-ref' when args.contains('refs/heads') => 'main\t*\t\n',
      _ => '',
    };
    return GitResult(0, out, '');
  }

  @override
  Future<String> version() async => 'git version 2';
  @override
  Future<bool> isRepository(String path) async => true;
}

Widget _app(_FakeGit git, {RepoData data = const RepoData(tags: ['v1'])}) =>
    ProviderScope(
      overrides: [
        lfsLocksProvider.overrideWith((ref, repo) async => LfsLockState.none),
        gitServiceProvider.overrideWithValue(git),
        settingsProvider.overrideWith(
          (ref) => SettingsController(
            InMemorySettingsRepository(),
            const AppSettings(confirmDestructive: false),
          ),
        ),
        repoDataProvider('/r').overrideWith((ref) async => data),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: Scaffold(body: RepoSidebar(onCollapse: () {})),
      ),
    );

Future<void> _openMenu(WidgetTester tester, _FakeGit git) async {
  await tester.pumpWidget(_app(git));
  final c = ProviderScope.containerOf(tester.element(find.byType(RepoSidebar)));
  c.read(workspaceProvider.notifier).openRepo('/r');
  await tester.pumpAndSettle();
  await tester.tap(find.text('v1'), buttons: kSecondaryButton);
  await tester.pumpAndSettle();
}

Future<void> _answer(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.tap(find.widgetWithText(FilledButton, 'OK'));
  await tester.pumpAndSettle();
}

bool _ran(_FakeGit git, List<String> argv) =>
    git.calls.any((c) => c.join('\u0000') == argv.join('\u0000'));

/// Whether some box behind [label] is painted with the selection fill.
bool _filled(WidgetTester tester, String label) => tester
    .widgetList<Container>(
      find.ancestor(of: find.text(label), matching: find.byType(Container)),
    )
    .any((c) => c.color == AppTokens.dark().active);

const _tipped = RepoData(
  tags: ['v1', 'v2'],
  tagTips: {'v1': 'aaa111', 'v2': 'bbb222'},
);

Future<ProviderContainer> _show(WidgetTester tester, _FakeGit git) async {
  await tester.pumpWidget(_app(git, data: _tipped));
  final c = ProviderScope.containerOf(tester.element(find.byType(RepoSidebar)));
  c.read(workspaceProvider.notifier).openRepo('/r');
  await tester.pumpAndSettle();
  return c;
}

void main() {
  testWidgets('Clicking a tag selects its commit in the graph', (tester) async {
    final c = await _show(tester, _FakeGit());

    await tester.tap(find.text('v2'));
    // A single click lands once the double-click window has passed.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();

    expect(c.read(selectedCommitProvider), 'bbb222');
  });

  testWidgets('Double-clicking a tag checks it out detached', (tester) async {
    final git = _FakeGit();
    await _show(tester, git);

    await tester.tap(find.text('v2'));
    await tester.pump(kDoubleTapMinTime);
    await tester.tap(find.text('v2'));
    await tester.pumpAndSettle();

    expect(_ran(git, ['checkout', '--detach', 'refs/tags/v2']), isTrue);
  });

  testWidgets('Double-clicking a tag on no commit checks nothing out', (
    tester,
  ) async {
    final git = _FakeGit();
    await tester.pumpWidget(
      _app(
        git,
        data: const RepoData(tags: ['blob'], tagTips: {'blob': ''}),
      ),
    );
    final c = ProviderScope.containerOf(
      tester.element(find.byType(RepoSidebar)),
    );
    c.read(workspaceProvider.notifier).openRepo('/r');
    await tester.pumpAndSettle();

    await tester.tap(find.text('blob'));
    await tester.pump(kDoubleTapMinTime);
    await tester.tap(find.text('blob'));
    await tester.pumpAndSettle();

    expect(git.calls.where((c) => c.first == 'checkout'), isEmpty);
  });

  testWidgets('A single click on a tag checks nothing out', (tester) async {
    final git = _FakeGit();
    await _show(tester, git);

    await tester.tap(find.text('v2'));
    // A single click lands once the double-click window has passed.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();

    expect(git.calls.where((c) => c.first == 'checkout'), isEmpty);
  });

  testWidgets('The tag on the selected commit is highlighted, others are not', (
    tester,
  ) async {
    final c = await _show(tester, _FakeGit());
    expect(_filled(tester, 'v1'), isFalse);
    expect(_filled(tester, 'v2'), isFalse);

    c.read(selectedCommitProvider.notifier).state = 'aaa111';
    await tester.pumpAndSettle();

    expect(_filled(tester, 'v1'), isTrue);
    expect(_filled(tester, 'v2'), isFalse);
  });

  testWidgets('A tag on no commit selects nothing when clicked', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _FakeGit(),
        data: const RepoData(tags: ['blob'], tagTips: {'blob': ''}),
      ),
    );
    final c = ProviderScope.containerOf(
      tester.element(find.byType(RepoSidebar)),
    );
    c.read(workspaceProvider.notifier).openRepo('/r');
    await tester.pumpAndSettle();
    c.read(selectedCommitProvider.notifier).state = '';
    await tester.pumpAndSettle();

    // An empty tip must not match an empty selection.
    expect(_filled(tester, 'blob'), isFalse);
    c.read(selectedCommitProvider.notifier).state = null;
    await tester.tap(find.text('blob'));
    // A single click lands once the double-click window has passed.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();
    expect(c.read(selectedCommitProvider), isNull);
  });

  testWidgets('Checkout detaches at the tag by its full ref', (tester) async {
    final git = _FakeGit();
    await _openMenu(tester, git);

    await tester.tap(find.text('Checkout (detached HEAD)'));
    await tester.pumpAndSettle();

    expect(_ran(git, ['checkout', '--detach', 'refs/tags/v1']), isTrue);
  });

  testWidgets('Create branch from tag asks for a name and branches at the '
      'tagged commit', (tester) async {
    final git = _FakeGit();
    await _openMenu(tester, git);

    await tester.tap(find.text('Create branch from tag…'));
    await tester.pumpAndSettle();
    expect(find.text('Create branch'), findsOneWidget);
    await _answer(tester, 'fix');

    expect(_ran(git, ['branch', '--no-track', 'fix', 'c0ffee']), isTrue);
    // Branching is all it does: nothing is checked out.
    expect(git.calls.where((c) => c.first == 'checkout'), isEmpty);
  });

  testWidgets('Rename offers the current name and moves the tag', (
    tester,
  ) async {
    final git = _FakeGit();
    await _openMenu(tester, git);

    await tester.tap(find.text('Rename…'));
    await tester.pumpAndSettle();
    expect(find.text('Rename tag'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'v1'), findsOneWidget);
    await _answer(tester, 'v2');

    final i = git.calls.indexWhere((c) => c.first == 'update-ref');
    expect(i, isNot(-1));
    expect(git.stdins[i], contains('create refs/tags/v2 '));
    expect(git.stdins[i], contains('delete refs/tags/v1 '));
  });

  testWidgets('Rename to the same name does nothing', (tester) async {
    final git = _FakeGit();
    await _openMenu(tester, git);

    await tester.tap(find.text('Rename…'));
    await tester.pumpAndSettle();
    await _answer(tester, 'v1');

    expect(git.calls.where((c) => c.first == 'update-ref'), isEmpty);
  });
}
