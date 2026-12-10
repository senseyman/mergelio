import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/domain/ai/ollama.dart';
import 'package:mergelio/domain/git/conflict.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ai_commit.dart';
import 'package:mergelio/state/merge_session.dart';
import 'package:mergelio/ui/merge/merge_tool.dart';

class _FakeGit implements GitService {
  _FakeGit({this.broken = false});

  /// Every command fails the way a missing temp folder or a dead git would.
  final bool broken;

  /// Commands run so far.
  var calls = 0;

  /// When set, every command waits for it: a slow git.
  Completer<void>? gate;

  @override
  Future<GitResult> run(
    List<String> a, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    calls++;
    await gate?.future;
    if (broken) throw StateError('git is gone');
    return const GitResult(0, '', '');
  }

  @override
  Future<String> version() async => 'git version 2';
  @override
  Future<bool> isRepository(String path) async => true;
}

/// Answers each merge with the next entry; null stays silent until
/// cancelled.
class _Gen extends AiCommitGenerator {
  final List<String?> answers;
  final asked = <String>[];
  _Gen(this.answers)
    : super(
        base: Uri.parse('http://localhost:11434'),
        model: 'gemma3:4b',
        newClient: () async => (http.Client(), true),
      );

  @override
  Stream<String> chat(List<OllamaChatMessage> messages) {
    asked.add(messages.last.content);
    final a = answers.removeAt(0);
    return a == null ? StreamController<String>().stream : Stream.value(a);
  }
}

ConflictFile _file({Map<int, Resolution> resolutions = const {}}) =>
    ConflictFile(
      path: 'calc.py',
      parts: [
        ContextBlock(['def f():']),
        ConflictHunk(ours: ['    x = 1'], theirs: ['    x = 2'], line: 2),
        ContextBlock(['    pass']),
        ConflictHunk(ours: ['    y = 1'], theirs: ['    y = 2'], line: 8),
      ],
      resolutions: resolutions,
    );

Future<(ProviderContainer, AppLocalizations)> _pump(
  WidgetTester tester, {
  AiCommitGenerator? gen,
  ConflictFile? file,
  _FakeGit? git,
}) async {
  tester.view.physicalSize = const Size(1400, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final c = ProviderContainer(
    overrides: [
      gitServiceProvider.overrideWithValue(git ?? _FakeGit()),
      aiCommitGeneratorProvider.overrideWithValue(gen),
    ],
  );
  addTearDown(c.dispose);
  c.read(mergeSessionProvider('/r').notifier).state = MergeSession(
    branch: 'feature',
    files: [file ?? _file()],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: const Scaffold(body: MergeTool(repoPath: '/r')),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (c, await AppLocalizations.delegate.load(const Locale('en')));
}

ConflictFile _session(ProviderContainer c) =>
    c.read(mergeSessionProvider('/r'))!.files.single;

String _editorText(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField)).controller!.text;

void main() {
  testWidgets('no AI buttons without AI', (tester) async {
    await _pump(tester);
    expect(find.byKey(const ValueKey('merge-ai-1')), findsNothing);
    expect(find.byKey(const ValueKey('merge-ai-all')), findsNothing);
  });

  testWidgets('a suggestion opens in the editor and resolves only when used', (
    tester,
  ) async {
    // The model also repeats the line below the conflict; it is trimmed.
    final gen = _Gen(['```python\n    x = 3\n    pass\n```']);
    final (c, l) = await _pump(tester, gen: gen);
    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pumpAndSettle();

    expect(gen.asked.single, contains('    x = 1'));
    expect(gen.asked.single, contains('    x = 2'));
    expect(gen.asked.single, contains('feature'));
    expect(gen.asked.single, contains('def f():'));
    expect(_editorText(tester), '    x = 3');
    expect(find.text(l.aiMergeSuggestion), findsOneWidget);
    expect(_session(c).resolutions, isEmpty);

    await tester.tap(find.text(l.mtUseEdit));
    await tester.pumpAndSettle();
    expect(_session(c).resolutions[1], Resolution.custom);
    expect(_session(c).custom[1], ['    x = 3']);
    expect(find.text(l.aiMergeSuggestion), findsNothing);
  });

  testWidgets('cancel leaves the conflict as it was', (tester) async {
    final (c, l) = await _pump(tester, gen: _Gen([null]));
    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(l.cancel));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
    expect(_session(c).resolutions, isEmpty);
  });

  testWidgets('suggest all fills every unresolved conflict, resolves none', (
    tester,
  ) async {
    final gen = _Gen(['    y = 3']);
    final (c, l) = await _pump(
      tester,
      gen: gen,
      file: _file(resolutions: {1: Resolution.ours}),
    );
    await tester.tap(find.byKey(const ValueKey('merge-ai-all')));
    await tester.pumpAndSettle();

    // The resolved conflict is not asked about.
    expect(gen.asked, hasLength(1));
    expect(gen.asked.single, contains('    y = 1'));
    expect(_editorText(tester), '    y = 3');
    expect(_session(c).resolutions, {1: Resolution.ours});
  });

  testWidgets('cancelling one stops the rest', (tester) async {
    final gen = _Gen([null, '    y = 3']);
    final (_, l) = await _pump(tester, gen: gen);
    await tester.tap(find.byKey(const ValueKey('merge-ai-all')));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(l.cancel));
    await tester.pumpAndSettle();
    expect(gen.asked, hasLength(1));
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('one-sided line changes merge without asking the model', (
    tester,
  ) async {
    final gen = _Gen([]);
    final (c, l) = await _pump(
      tester,
      gen: gen,
      file: ConflictFile(
        path: 'label.py',
        parts: [
          ConflictHunk(
            base: ['def label(x):', '    return "x=" + str(x)'],
            ours: ['def label(x: int) -> str:', '    return "x=" + str(x)'],
            theirs: ['def label(x):', '    return f"x={x}"'],
            line: 1,
          ),
        ],
      ),
    );
    await tester.tap(find.byKey(const ValueKey('merge-ai-0')));
    await tester.pumpAndSettle();
    expect(gen.asked, isEmpty);
    expect(
      _editorText(tester),
      'def label(x: int) -> str:\n    return f"x={x}"',
    );
    expect(find.text(l.mergeLineByLine), findsOneWidget);
    expect(find.text(l.aiMergeSuggestion), findsNothing);
    expect(_session(c).resolutions, isEmpty);
  });

  testWidgets(
    'git failing to give the base still asks the model, and retries',
    (tester) async {
      final gen = _Gen(['    x = 3', '    x = 4']);
      final git = _FakeGit(broken: true);
      await _pump(tester, gen: gen, git: git);
      await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(gen.asked, hasLength(1));
      expect(gen.asked.single, contains('(not available)'));
      expect(_editorText(tester), '    x = 3');
      // A failed lookup is not kept: the next request tries git again.
      final before = git.calls;
      await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(gen.asked, hasLength(2));
      expect(git.calls, greaterThan(before));
    },
  );

  testWidgets('suggest all cannot be started twice at once', (tester) async {
    final gen = _Gen([null, null, null, null]);
    final git = _FakeGit()..gate = Completer<void>();
    final (_, l) = await _pump(tester, gen: gen, git: git);
    final all = find.byKey(const ValueKey('merge-ai-all'));
    await tester.tap(all);
    // git is still being read: no dialog covers the button yet.
    await tester.pump();
    await tester.tap(all, warnIfMissed: false);
    await tester.pump();
    git.gate!.complete();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(l.aiMergeTitle), findsOneWidget);
    await tester.tap(find.text(l.cancel));
    await tester.pumpAndSettle();
    expect(gen.asked, hasLength(1));
    expect(find.text(l.aiMergeTitle), findsNothing);
  });

  testWidgets('asking again over a hand edit asks first', (tester) async {
    final gen = _Gen(['    x = 3', '    x = 4']);
    final (_, l) = await _pump(tester, gen: gen);
    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '    x = 99');
    await tester.pump();
    // The note is about the model's text, which this no longer is.
    expect(find.text(l.aiMergeSuggestion), findsNothing);

    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pumpAndSettle();
    expect(find.text(l.aiMergeReplaceTitle), findsOneWidget);
    await tester.tap(find.text(l.cancel).last);
    await tester.pumpAndSettle();
    expect(gen.asked, hasLength(1));
    expect(_editorText(tester), '    x = 99');

    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.aiMergeReplace));
    await tester.pumpAndSettle();
    expect(gen.asked, hasLength(2));
    expect(_editorText(tester), '    x = 4');
  });

  testWidgets('asking again over an untouched suggestion just asks', (
    tester,
  ) async {
    final gen = _Gen(['    x = 3', '    x = 4']);
    final (_, l) = await _pump(tester, gen: gen);
    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('merge-ai-1')));
    await tester.pumpAndSettle();
    expect(find.text(l.aiMergeReplaceTitle), findsNothing);
    expect(_editorText(tester), '    x = 4');
  });
}
