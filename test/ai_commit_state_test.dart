import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/ai/commit_prompt.dart';
import 'package:mergelio/state/ai_commit.dart';
import 'package:mergelio/state/ollama.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';

import 'support/hermetic_git.dart';

void main() {
  group('context from the repository', () {
    late Directory dir;
    const git = HermeticGit();

    Future<void> g(List<String> args) async {
      final r = await git.run(args, repoPath: dir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')}: ${r.err}');
    }

    Future<void> write(String f, String c) =>
        File('${dir.path}/$f').writeAsString(c);

    Future<String> commit(String f, String c, String msg) async {
      await write(f, c);
      await g(['add', '.']);
      await g(['commit', '-q', '-m', msg]);
      return (await git.run(['rev-parse', 'HEAD'], repoPath: dir.path)).out;
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mergelio_ai_ctx_');
      await g(['init', '-q', '-b', 'main']);
      await g(['config', 'user.email', 't@example.com']);
      await g(['config', 'user.name', 'Tester']);
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    test('a plain commit sends the staged diff only', () async {
      await commit('a.txt', 'a\n', 'first');
      await write('a.txt', 'a\nstaged line\n');
      await g(['add', '.']);
      await write('a.txt', 'a\nstaged line\nunstaged line\n');

      final input = await composerAiInput(git, dir.path);
      expect(input.kind, CommitContextKind.commit);
      expect(input.diff, contains('+staged line'));
      expect(input.diff, isNot(contains('unstaged line')));
    });

    test('amend sends the last commit and the staged changes', () async {
      await commit('a.txt', 'a\n', 'first');
      await commit('b.txt', 'b\n', 'add b\n\nbecause');
      await write('c.txt', 'c\n');
      await g(['add', '.']);

      final input = await composerAiInput(git, dir.path, amend: true);
      expect(input.kind, CommitContextKind.amend);
      expect(input.notes, contains('add b'));
      expect(input.diff, contains('b.txt'));
      expect(input.diff, contains('c.txt'));
      expect(input.diff, isNot(contains('a.txt')));
    });

    test('amending the first commit works without a parent', () async {
      await commit('a.txt', 'a\n', 'first');
      final input = await composerAiInput(git, dir.path, amend: true);
      expect(input.diff, contains('a.txt'));
    });

    test('a merge in progress lists the incoming commits', () async {
      await commit('a.txt', 'a\n', 'first');
      await g(['checkout', '-q', '-b', 'topic']);
      await commit('t.txt', 't\n', 'topic work');
      await g(['checkout', '-q', 'main']);
      await commit('m.txt', 'm\n', 'main work');
      await g(['merge', '--no-ff', '--no-commit', 'topic']);

      final input = await composerAiInput(git, dir.path);
      expect(input.kind, CommitContextKind.merge);
      expect(input.notes, contains('topic work'));
      expect(input.notes, isNot(contains('main work')));
      expect(input.diff, contains('t.txt'));
    });

    test('a squash merge sends git\'s squash message', () async {
      await commit('a.txt', 'a\n', 'first');
      await g(['checkout', '-q', '-b', 'topic']);
      await commit('t.txt', 't\n', 'topic work');
      await g(['checkout', '-q', 'main']);
      await g(['merge', '--squash', 'topic']);

      final input = await composerAiInput(git, dir.path);
      expect(input.kind, CommitContextKind.squashMerge);
      expect(input.notes, contains('topic work'));
      expect(input.diff, contains('t.txt'));
    });

    test('a merge commit sends what it brought in, as a plain diff', () async {
      await commit('a.txt', 'a\n', 'first');
      await g(['checkout', '-q', '-b', 'topic']);
      await commit('t.txt', 't\n', 'topic work');
      await g(['checkout', '-q', 'main']);
      await commit('m.txt', 'm\n', 'main work');
      await g(['merge', '--no-ff', '-q', '-m', 'Merge topic', 'topic']);
      final sha = (await git.run([
        'rev-parse',
        'HEAD',
      ], repoPath: dir.path)).out;

      final input = await commitAiInput(
        git,
        dir.path,
        sha,
        CommitContextKind.reword,
      );
      expect(input.diff, contains('t.txt'));
      expect(input.diff, isNot(contains('m.txt')));
      expect(input.diff, isNot(contains('@@@')));
    });

    test('an existing commit sends its message and its own diff', () async {
      await commit('a.txt', 'a\n', 'first');
      final sha = await commit('b.txt', 'b\n', 'add b');
      await commit('c.txt', 'c\n', 'add c');

      final input = await commitAiInput(
        git,
        dir.path,
        sha,
        CommitContextKind.squashed,
        conventional: true,
      );
      expect(input.kind, CommitContextKind.squashed);
      expect(input.notes, 'add b');
      expect(input.diff, contains('b.txt'));
      expect(input.diff, isNot(contains('c.txt')));
      expect(input.conventional, isTrue);
    });
  });

  group('generator', () {
    ProviderContainer container(AppSettings s, http.Client client) {
      final c = ProviderContainer(
        overrides: [
          settingsProvider.overrideWith(
            (ref) => SettingsController(InMemorySettingsRepository(), s),
          ),
          ollamaHttpClientProvider.overrideWithValue(client),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('ready only with AI on, a model and a usable address', () {
      final mock = MockClient((_) async => http.Response('', 500));
      expect(
        container(const AppSettings(), mock).read(aiCommitReadyProvider),
        isFalse,
      );
      expect(
        container(
          const AppSettings(ollamaEnabled: true),
          mock,
        ).read(aiCommitReadyProvider),
        isFalse,
      );
      expect(
        container(
          const AppSettings(
            ollamaEnabled: true,
            ollamaModel: 'm',
            ollamaUrl: 'ftp://x',
          ),
          mock,
        ).read(aiCommitReadyProvider),
        isFalse,
      );
      expect(
        container(
          const AppSettings(ollamaEnabled: true, ollamaModel: 'm'),
          mock,
        ).read(aiCommitReadyProvider),
        isTrue,
      );
    });

    test('streams the chosen model\'s answer to the commit prompt', () async {
      String? sent;
      final mock = MockClient.streaming((req, body) async {
        sent = await body.bytesToString();
        return http.StreamedResponse(
          Stream.value(
            utf8.encode('{"message":{"content":"Add b"},"done":true}\n'),
          ),
          200,
        );
      });
      final c = container(
        const AppSettings(ollamaEnabled: true, ollamaModel: 'gemma3:4b'),
        mock,
      );
      final gen = c.read(aiCommitGeneratorProvider)!;
      expect(gen.model, 'gemma3:4b');
      expect(gen.remoteHost, isNull);
      final text = await gen
          .generate(
            const CommitPromptInput(
              kind: CommitContextKind.commit,
              diff: '+hello',
            ),
          )
          .join();
      expect(text, 'Add b');
      final body = jsonDecode(sent!) as Map;
      expect(body['model'], 'gemma3:4b');
      expect(jsonEncode(body['messages']), contains('+hello'));
    });

    test('a server elsewhere is named so the dialog can say so', () {
      final mock = MockClient((_) async => http.Response('', 500));
      final gen = container(
        const AppSettings(
          ollamaEnabled: true,
          ollamaModel: 'm',
          ollamaUrl: 'http://gpu-box:11434',
        ),
        mock,
      ).read(aiCommitGeneratorProvider)!;
      expect(gen.remoteHost, 'gpu-box');
    });

    test('none when not ready', () {
      final mock = MockClient((_) async => http.Response('', 500));
      expect(
        container(const AppSettings(), mock).read(aiCommitGeneratorProvider),
        isNull,
      );
    });
  });
}
