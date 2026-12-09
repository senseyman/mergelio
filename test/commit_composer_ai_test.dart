import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:http/http.dart' as http;
import 'package:mergelio/data/kv_store.dart';
import 'package:mergelio/domain/ai/commit_prompt.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/git/commit_message.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ai_commit.dart';
import 'package:mergelio/state/commit_composer.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/lfs.dart';
import 'package:mergelio/state/merge_session.dart';
import 'package:mergelio/state/operation_journal.dart';
import 'package:mergelio/state/repo_actions.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/workspace/working_tree_panel.dart';

class _FakeGit implements GitService {
  /// What `git log -1 --format=%B` answers: HEAD's message, for amend.
  final String headMessage;
  _FakeGit([this.headMessage = '']);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async => args.first == 'log'
      ? GitResult(0, headMessage, '')
      : const GitResult(0, '', '');

  @override
  Future<String> version() async => 'git version 2';
  @override
  Future<bool> isRepository(String path) async => true;
}

typedef _Call = ({
  String summary,
  String description,
  bool signoff,
  List<String> coauthors,
  List<CommitTrailer> trailers,
});

class _FakeActions implements RepoActions {
  final calls = <_Call>[];
  var mergeMessage = '';

  /// When set, a commit does not finish until it completes.
  Completer<void>? gate;

  @override
  Future<String> pendingMergeMessage() async => mergeMessage;

  @override
  Future<CommitOutcome> commit(
    String summary, {
    String description = '',
    bool amend = false,
    bool sign = false,
    bool noVerify = false,
    bool signoff = false,
    List<String> coauthors = const [],
    List<CommitTrailer> trailers = const [],
  }) async {
    calls.add((
      summary: summary,
      description: description,
      signoff: signoff,
      coauthors: coauthors,
      trailers: trailers,
    ));
    await gate?.future;
    return const CommitOutcome(committed: true);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _staged = WorkingFile(path: 'staged.txt', index: GitChange.modified);

RepoData _data(String branch) => RepoData(
  working: const [_staged],
  branches: [Branch(name: branch, current: true)],
);

Widget _harness(
  _FakeActions actions,
  KeyValueStore kv, {
  String branch = 'main',
  String template = '',
  List<Issue> issues = const [],
  String headMessage = '',
  PendingOp? pending,
  Future<void>? templateGate,
  String Function()? templateSource,
  AiCommitGenerator? generator,
  bool staged = true,
}) => ProviderScope(
  overrides: [
    aiCommitGeneratorProvider.overrideWithValue(generator),
    aiCommitReadyProvider.overrideWithValue(generator != null),
    lfsLocksProvider.overrideWith((ref, repo) async => LfsLockState.none),
    gitServiceProvider.overrideWithValue(_FakeGit(headMessage)),
    pendingOpProvider('/r').overrideWith((ref) async => pending),
    repoActionsProvider.overrideWith((ref, path) => actions),
    kvStoreProvider.overrideWithValue(kv),
    commitTemplateProvider.overrideWith((ref, path) async {
      await templateGate;
      return (text: templateSource?.call() ?? template, commentChar: '#');
    }),
    issuePanelProvider.overrideWith((ref, path) async => issues),
    settingsProvider.overrideWith(
      (ref) =>
          SettingsController(InMemorySettingsRepository(), const AppSettings()),
    ),
  ],
  child: MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: ThemeData(extensions: [AppTokens.dark()]),
    home: Scaffold(
      body: WorkingTreePanel(
        repoPath: '/r',
        data: staged
            ? _data(branch)
            : RepoData(
                working: const [
                  WorkingFile(
                    path: 'unstaged.txt',
                    worktree: GitChange.modified,
                  ),
                ],
                branches: [Branch(name: branch, current: true)],
              ),
      ),
    ),
  ),
);

Finder _field(String hint) => find.widgetWithText(TextField, hint);

String _text(WidgetTester tester, String hint) =>
    tester.widget<TextField>(_field(hint)).controller!.text;

Future<void> _pump(WidgetTester tester, Widget w) async {
  tester.view.physicalSize = const Size(1200, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(w);
  await tester.pumpAndSettle();
}

class _Gen extends AiCommitGenerator {
  final String answer;
  final inputs = <CommitPromptInput>[];
  _Gen(this.answer)
    : super(
        base: Uri.parse('http://localhost:11434'),
        model: 'gemma3:4b',
        newClient: () async => (http.Client(), true),
      );

  @override
  Stream<String> generate(CommitPromptInput input) {
    inputs.add(input);
    return Stream.value(answer);
  }
}

void main() {
  testWidgets('no AI button unless AI is ready', (tester) async {
    await _pump(tester, _harness(_FakeActions(), InMemoryKeyValueStore()));
    expect(find.byKey(const ValueKey('composer-ai')), findsNothing);
  });

  testWidgets('with nothing staged the AI button is off', (tester) async {
    await _pump(
      tester,
      _harness(
        _FakeActions(),
        InMemoryKeyValueStore(),
        generator: _Gen('x'),
        staged: false,
      ),
    );
    final button = tester.widget<IconButton>(
      find.byKey(const ValueKey('composer-ai')),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('the AI button fills summary and description', (tester) async {
    final gen = _Gen('Add the staged file\n\nIt was missing.');
    await _pump(
      tester,
      _harness(_FakeActions(), InMemoryKeyValueStore(), generator: gen),
    );
    await tester.enterText(_field('Summary'), 'typed');
    await tester.tap(find.byKey(const ValueKey('composer-ai')));
    await tester.pumpAndSettle();

    expect(gen.inputs.single.kind, CommitContextKind.commit);
    expect(_text(tester, 'Summary'), 'Add the staged file');
    expect(_text(tester, 'Description'), 'It was missing.');
  });

  testWidgets('in Conventional Commits mode the type is taken apart', (
    tester,
  ) async {
    final kv = InMemoryKeyValueStore();
    await ComposerStore(
      kv,
      '/r',
    ).savePrefs(const ComposerPrefs(conventional: true));
    final gen = _Gen('fix(git): stop at break');
    await _pump(tester, _harness(_FakeActions(), kv, generator: gen));
    await tester.tap(find.byKey(const ValueKey('composer-ai')));
    await tester.pumpAndSettle();

    expect(gen.inputs.single.conventional, isTrue);
    expect(_text(tester, 'Summary'), 'stop at break');
    expect(_text(tester, 'scope'), 'git');
  });

  testWidgets('amend asks for an amend message', (tester) async {
    final gen = _Gen('Reworded');
    await _pump(
      tester,
      _harness(
        _FakeActions(),
        InMemoryKeyValueStore(),
        generator: gen,
        headMessage: 'old',
      ),
    );
    await tester.tap(find.text('Amend'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('composer-ai')));
    await tester.pumpAndSettle();
    expect(gen.inputs.single.kind, CommitContextKind.amend);
    expect(_text(tester, 'Summary'), 'Reworded');
  });
}
