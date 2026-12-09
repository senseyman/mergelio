import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/ai/ollama_client.dart';
import 'package:mergelio/domain/ai/commit_prompt.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ai_commit.dart';
import 'package:mergelio/ui/common/ai_message_dialog.dart';

/// A generator whose answer the test hands out piece by piece.
class _Fake extends AiCommitGenerator {
  final StreamController<String> answer;
  var cancelled = false;
  _Fake(this.answer, {String url = 'http://localhost:11434'})
    : super(
        base: Uri.parse(url),
        model: 'gemma3:4b',
        newClient: () async => (http.Client(), true),
      );

  @override
  Stream<String> generate(CommitPromptInput input) {
    answer.onCancel = () => cancelled = true;
    return answer.stream;
  }
}

const _input = CommitPromptInput(kind: CommitContextKind.commit, diff: 'x');

Future<(Future<String?>, AppLocalizations)> _open(
  WidgetTester tester,
  AiCommitGenerator gen, {
  String? fallback,
  String? subtitle,
  Future<CommitPromptInput> Function()? input,
}) async {
  late Future<String?> result;
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(extensions: [AppTokens.dark()]),
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => result = showAiMessageDialog(
              context,
              generator: gen,
              input: input ?? () async => _input,
              fallback: fallback,
              subtitle: subtitle,
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pump();
  await tester.pump();
  final l = await AppLocalizations.delegate.load(const Locale('en'));
  return (result, l);
}

void main() {
  testWidgets('shows the model while writing and returns the clean message', (
    tester,
  ) async {
    final answer = StreamController<String>();
    final (result, l) = await _open(tester, _Fake(answer), subtitle: 'SUB');
    expect(find.text(l.aiGenWorking('gemma3:4b')), findsOneWidget);
    expect(find.text('SUB'), findsOneWidget);
    expect(find.textContaining('sent to'), findsNothing);

    answer.add('```\nAdd x');
    answer.add('\n\nBody\n```');
    await answer.close();
    await tester.pumpAndSettle();
    expect(await result, 'Add x\n\nBody');
    expect(find.text(l.aiGenWorking('gemma3:4b')), findsNothing);
  });

  testWidgets('a server elsewhere is named', (tester) async {
    final (_, l) = await _open(
      tester,
      _Fake(StreamController<String>(), url: 'http://gpu-box:11434'),
    );
    expect(find.text(l.aiGenRemote('gpu-box')), findsOneWidget);
  });

  testWidgets('cancel stops the model and returns nothing', (tester) async {
    final answer = StreamController<String>();
    final gen = _Fake(answer);
    final (result, l) = await _open(tester, gen);
    answer.add('Add');
    await tester.pump();
    await tester.tap(find.text(l.cancel));
    await tester.pumpAndSettle();
    expect(await result, isNull);
    expect(gen.cancelled, isTrue);
  });

  testWidgets('a failure is shown until closed', (tester) async {
    final answer = StreamController<String>();
    final (result, l) = await _open(tester, _Fake(answer));
    answer.addError(Exception('boom'));
    await tester.pumpAndSettle();
    expect(find.textContaining('boom'), findsOneWidget);
    await tester.tap(find.text(l.close));
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  testWidgets('an answer with nothing in it is a failure', (tester) async {
    final answer = StreamController<String>();
    final (result, l) = await _open(tester, _Fake(answer));
    answer.add('<think>hm</think>');
    await answer.close();
    await tester.pumpAndSettle();
    expect(find.text(l.aiGenFailed(l.aiGenNothing)), findsOneWidget);
  });

  group('with git\'s message to fall back on', () {
    testWidgets('cancel turns into an editor; apply returns the edit', (
      tester,
    ) async {
      final answer = StreamController<String>();
      final (result, l) = await _open(
        tester,
        _Fake(answer),
        fallback: 'add a\n\nadd b',
      );
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      expect(find.text(l.aiGenOwnTitle), findsOneWidget);
      final field = find.byType(TextField);
      expect(
        tester.widget<TextField>(field).controller!.text,
        'add a\n\nadd b',
      );
      await tester.enterText(field, 'Add a and b');
      await tester.tap(find.text(l.apply));
      await tester.pumpAndSettle();
      expect(await result, 'Add a and b');
    });

    testWidgets('an answer arriving after cancel does not override the edit', (
      tester,
    ) async {
      final answer = StreamController<String>();
      final (result, l) = await _open(tester, _Fake(answer), fallback: 'git');
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      if (answer.hasListener) {
        answer.add('Late AI message');
        await answer.close();
      }
      await tester.pumpAndSettle();
      expect(find.text(l.aiGenOwnTitle), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Mine');
      await tester.tap(find.text(l.apply));
      await tester.pumpAndSettle();
      expect(await result, 'Mine');
    });

    testWidgets('cancel while the changes are read never starts the model', (
      tester,
    ) async {
      final ready = Completer<CommitPromptInput>();
      final answer = StreamController<String>();
      final gen = _Fake(answer);
      final (result, l) = await _open(
        tester,
        gen,
        fallback: 'git',
        input: () => ready.future,
      );
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      ready.complete(_input);
      await tester.pumpAndSettle();
      expect(answer.hasListener, isFalse);
      expect(find.text(l.aiGenOwnTitle), findsOneWidget);
      await tester.tap(find.text(l.aiGenKeep));
      await tester.pumpAndSettle();
      expect(await result, isNull);
    });

    testWidgets('reading the changes failing after cancel shows no error', (
      tester,
    ) async {
      final ready = Completer<CommitPromptInput>();
      final (_, l) = await _open(
        tester,
        _Fake(StreamController<String>()),
        fallback: 'git',
        input: () => ready.future,
      );
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      ready.completeError(StateError('git died'));
      await tester.pumpAndSettle();
      expect(find.textContaining('git died'), findsNothing);
      expect(find.text(l.aiGenOwnTitle), findsOneWidget);
    });

    testWidgets('keep returns nothing', (tester) async {
      final answer = StreamController<String>();
      final (result, l) = await _open(tester, _Fake(answer), fallback: 'git');
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.aiGenKeep));
      await tester.pumpAndSettle();
      expect(await result, isNull);
    });

    testWidgets('applying git\'s text unchanged returns nothing', (
      tester,
    ) async {
      final answer = StreamController<String>();
      final (result, l) = await _open(tester, _Fake(answer), fallback: 'git');
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.apply));
      await tester.pumpAndSettle();
      expect(await result, isNull);
    });

    testWidgets('the editor opens at the start of git\'s message', (
      tester,
    ) async {
      final answer = StreamController<String>();
      final (_, l) = await _open(
        tester,
        _Fake(answer),
        fallback: 'first line\n\n${'body\n' * 30}',
      );
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.controller!.selection.baseOffset, 0);
    });

    testWidgets('Ollama not answering is said plainly', (tester) async {
      final answer = StreamController<String>();
      final (_, l) = await _open(tester, _Fake(answer), fallback: 'git');
      answer.addError(
        const OllamaChatException(
          'ClientException with SocketException: Connection refused',
          unreachable: true,
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(
          l.aiGenFailed(l.aiOllamaUnreachable('http://localhost:11434')),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('SocketException'), findsNothing);
    });

    testWidgets('a failure goes to the editor with the reason', (tester) async {
      final answer = StreamController<String>();
      final (_, l) = await _open(tester, _Fake(answer), fallback: 'git');
      answer.addError(Exception('down'));
      await tester.pumpAndSettle();
      expect(find.text(l.aiGenOwnTitle), findsOneWidget);
      expect(find.textContaining('down'), findsOneWidget);
    });

    testWidgets('success applies the AI message straight away', (tester) async {
      final answer = StreamController<String>();
      final (result, _) = await _open(tester, _Fake(answer), fallback: 'git');
      answer.add('Combine a and b');
      await answer.close();
      await tester.pumpAndSettle();
      expect(await result, 'Combine a and b');
    });
  });
}
