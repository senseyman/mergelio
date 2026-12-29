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
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/ai_commit.dart';
import 'package:mergelio/state/operation_journal.dart';
import 'package:mergelio/state/repo_actions.dart';
import 'package:mergelio/ui/workspace/edit_commit_message.dart';

class _FakeGit implements GitService {
  @override
  Future<GitResult> run(
    List<String> a, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async => const GitResult(0, '', '');
  @override
  Future<String> version() async => 'git version 2';
  @override
  Future<bool> isRepository(String path) async => true;
}

class _FakeActions implements RepoActions {
  @override
  Future<List<String>> remoteBranchesContaining(String sha) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Gen extends AiCommitGenerator {
  _Gen()
    : super(
        base: Uri.parse('http://localhost:11434'),
        model: 'gemma3:4b',
        newClient: () async => (http.Client(), true),
      );

  @override
  Stream<String> generate(CommitPromptInput input) =>
      Stream.value('New subject\n\n- New body');
}

final _commit = Commit(
  sha: 'abc',
  message: 'old',
  author: 'A',
  authorEmail: 'a@a',
  date: DateTime(2026),
);

void main() {
  testWidgets(
    'AI still works after the widget that opened the dialog is gone',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final showLauncher = ValueNotifier(true);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            commitBodyProvider.overrideWith((ref, key) async => ''),
            gitServiceProvider.overrideWithValue(_FakeGit()),
            kvStoreProvider.overrideWithValue(InMemoryKeyValueStore()),
            repoActionsProvider.overrideWith((ref, path) => _FakeActions()),
            aiCommitGeneratorProvider.overrideWithValue(_Gen()),
            aiCommitReadyProvider.overrideWithValue(true),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(extensions: [AppTokens.dark()]),
            home: Scaffold(
              body: ValueListenableBuilder<bool>(
                valueListenable: showLauncher,
                builder: (_, show, _) => show
                    ? Consumer(
                        builder: (context, ref, _) => TextButton(
                          onPressed: () => editCommitMessage(
                            context,
                            ref,
                            repoPath: '/r',
                            commit: _commit,
                          ),
                          child: const Text('open'),
                        ),
                      )
                    : const SizedBox(),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      // A refresh rebuilds the graph under the open dialog.
      showLauncher.value = false;
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('edit-message-ai')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final fields = tester
          .widgetList<TextField>(find.byType(TextField))
          .toList();
      expect(fields[0].controller!.text, 'New subject');
      expect(fields[1].controller!.text, '- New body');
    },
  );
}
