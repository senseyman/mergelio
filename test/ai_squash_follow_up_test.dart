import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/kv_store.dart';
import 'package:mergelio/domain/ai/commit_prompt.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/git_writer.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ai_commit.dart';
import 'package:mergelio/state/operation_journal.dart';
import 'package:mergelio/state/repo_actions.dart';
import 'package:mergelio/ui/workspace/ai_squash_follow_up.dart';

const _repo = '/repo';

class _FakeGit implements GitService {
  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async => const GitResult(0, '', '');

  @override
  Future<String> version() async => 'git version 2.50.0';
  @override
  Future<bool> isRepository(String path) async => true;
}

class _Actions extends RepoActions {
  _Actions(super.ref, super.path, super.writer);

  Map<String, String>? reworded;

  @override
  Future<String> commitMessage(String sha) async =>
      'git joined $sha\n\nsquashed in';

  @override
  Future<void> rewordCommits(Map<String, String> messages) async =>
      reworded = messages;
}

/// Answers each generation with the next entry: a message, or null to stay
/// silent until cancelled.
class _Gen extends AiCommitGenerator {
  final List<String?> answers;
  final asked = <CommitContextKind>[];
  _Gen(this.answers)
    : super(
        base: Uri.parse('http://localhost:11434'),
        model: 'gemma3:4b',
        newClient: () async => (http.Client(), true),
      );

  @override
  Stream<String> generate(CommitPromptInput input) {
    asked.add(input.kind);
    final a = answers.removeAt(0);
    return a == null ? StreamController<String>().stream : Stream.value(a);
  }
}

Future<(_Actions, ProviderContainer, AppLocalizations)> _pump(
  WidgetTester tester,
  _Gen gen,
) async {
  late _Actions actions;
  final container = ProviderContainer(
    overrides: [
      gitServiceProvider.overrideWithValue(_FakeGit()),
      kvStoreProvider.overrideWithValue(InMemoryKeyValueStore()),
      aiCommitGeneratorProvider.overrideWithValue(gen),
      repoActionsProvider.overrideWith((ref, path) {
        actions = _Actions(ref, path, GitWriter(_FakeGit(), path));
        ref.onDispose(actions.dispose);
        return actions;
      }),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: const Scaffold(
          body: AiSquashFollowUp(repoPath: _repo, child: SizedBox()),
        ),
      ),
    ),
  );
  container.read(repoActionsProvider(_repo));
  final l = await AppLocalizations.delegate.load(const Locale('en'));
  return (actions, container, l);
}

/// Frames enough for a dialog to open or close; pumpAndSettle cannot be used
/// while a silent model leaves the spinner running.
Future<void> _frames(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets('writes each squashed commit\'s message and applies them once', (
    tester,
  ) async {
    final gen = _Gen(['Combine one', 'Combine two']);
    final (actions, c, _) = await _pump(tester, gen);
    c.read(aiSquashRequestProvider(_repo).notifier).state = ['aaa', 'bbb'];
    await tester.pumpAndSettle();

    expect(gen.asked, [CommitContextKind.squashed, CommitContextKind.squashed]);
    expect(actions.reworded, {'aaa': 'Combine one', 'bbb': 'Combine two'});
    expect(c.read(aiSquashRequestProvider(_repo)), isNull);
  });

  testWidgets('cancel lets the user write it, or keep git\'s', (tester) async {
    final gen = _Gen([null, null]);
    final (actions, c, l) = await _pump(tester, gen);
    c.read(aiSquashRequestProvider(_repo).notifier).state = ['aaa', 'bbb'];
    await _frames(tester);

    expect(find.text(l.aiGenProgress(1, 2, 'git joined aaa')), findsOneWidget);
    await tester.tap(find.text(l.cancel));
    await _frames(tester);
    await tester.enterText(find.byType(TextField), 'My own message');
    await tester.tap(find.text(l.apply));
    await _frames(tester);

    expect(find.text(l.aiGenProgress(2, 2, 'git joined bbb')), findsOneWidget);
    await tester.tap(find.text(l.cancel));
    await _frames(tester);
    await tester.tap(find.text(l.aiGenKeep));
    await _frames(tester);

    expect(actions.reworded, {'aaa': 'My own message'});
  });

  testWidgets('keeping every message rewrites nothing', (tester) async {
    final gen = _Gen([null]);
    final (actions, c, l) = await _pump(tester, gen);
    c.read(aiSquashRequestProvider(_repo).notifier).state = ['aaa'];
    await _frames(tester);
    await tester.tap(find.text(l.cancel));
    await _frames(tester);
    await tester.tap(find.text(l.aiGenKeep));
    await _frames(tester);
    expect(actions.reworded, isNull);
  });

  testWidgets('a request waiting before the widget appears is taken up', (
    tester,
  ) async {
    final gen = _Gen(['Combined']);
    late _Actions actions;
    final container = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(_FakeGit()),
        kvStoreProvider.overrideWithValue(InMemoryKeyValueStore()),
        aiCommitGeneratorProvider.overrideWithValue(gen),
        repoActionsProvider.overrideWith((ref, path) {
          actions = _Actions(ref, path, GitWriter(_FakeGit(), path));
          ref.onDispose(actions.dispose);
          return actions;
        }),
      ],
    );
    addTearDown(container.dispose);
    container.read(aiSquashRequestProvider(_repo).notifier).state = ['aaa'];
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(extensions: [AppTokens.dark()]),
          home: const Scaffold(
            body: AiSquashFollowUp(repoPath: _repo, child: SizedBox()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(actions.reworded, {'aaa': 'Combined'});
  });
}
