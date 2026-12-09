import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/domain/git/rebase_plan.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/ui/rebase/rebase_editor.dart';

void main() {
  RebasePlan? result;
  setUp(() => result = null);

  final steps = [
    for (var i = 0; i < 3; i++)
      RebaseStep('sha$i', RebaseAction.pick, message: 'commit $i'),
  ];

  Future<AppLocalizations> open(
    WidgetTester tester, {
    String? aiModel,
    Future<String?> Function(BuildContext, RebaseStep)? onAiReword,
  }) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async => result = await showRebaseEditor(
                context,
                steps: steps,
                onto: 'a1b2c3d',
                aiModel: aiModel,
                onAiReword: onAiReword,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return AppLocalizations.delegate.load(const Locale('en'));
  }

  Future<void> start(WidgetTester tester) async {
    await tester.tap(find.text('Start rebase'));
    await tester.pumpAndSettle();
  }

  testWidgets('no AI toggle without AI, even when squashing', (tester) async {
    final l = await open(tester);
    await tester.tap(find.text(l.rbPresetSquashAll));
    await tester.pumpAndSettle();
    expect(find.text(l.rbAiSquash), findsNothing);
    await start(tester);
    expect(result!.aiSquash, isFalse);
  });

  testWidgets('the toggle appears only once something is squashed', (
    tester,
  ) async {
    final l = await open(tester, aiModel: 'gemma3:4b');
    expect(find.text(l.rbAiSquash), findsNothing);

    await tester.tap(find.text(l.rbPresetSquashKeepFirst));
    await tester.pumpAndSettle();
    // Fixups keep the first message: nothing for AI to write.
    expect(find.text(l.rbAiSquash), findsNothing);

    await tester.tap(find.text(l.rbPresetSquashAll));
    await tester.pumpAndSettle();
    expect(find.text(l.rbAiSquash), findsOneWidget);
    expect(find.text(l.rbAiSquashHint('gemma3:4b')), findsOneWidget);
  });

  testWidgets('off by default; turned on it goes with the plan', (
    tester,
  ) async {
    final l = await open(tester, aiModel: 'm');
    await tester.tap(find.text(l.rbPresetSquashAll));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.rbAiSquash));
    await tester.pumpAndSettle();
    await start(tester);
    expect(result!.aiSquash, isTrue);
  });

  testWidgets('switching back to no squash drops the choice', (tester) async {
    final l = await open(tester, aiModel: 'm');
    await tester.tap(find.text(l.rbPresetSquashAll));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.rbAiSquash));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.rbPresetAsIs));
    await tester.pumpAndSettle();
    await start(tester);
    expect(result!.aiSquash, isFalse);
  });

  testWidgets('a reword row can have its message written by AI', (
    tester,
  ) async {
    RebaseStep? asked;
    final l = await open(
      tester,
      aiModel: 'm',
      onAiReword: (ctx, s) async {
        asked = s;
        // The editor's own context: the graph that opened it may be gone.
        expect(ModalRoute.of(ctx), isA<DialogRoute<dynamic>>());
        return 'Better subject\n\nWith a body';
      },
    );
    await tester.tap(find.text(l.rbCustomize));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reword-ai-sha1')), findsNothing);

    await tester.tap(find.byType(DropdownButton<RebaseAction>).at(1));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('reword — ').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('reword-ai-sha1')));
    await tester.pumpAndSettle();
    expect(asked!.sha, 'sha1');
    await start(tester);
    final reworded = result!.steps.firstWhere((s) => s.sha == 'sha1');
    expect(reworded.action, RebaseAction.reword);
    expect(reworded.message, 'Better subject\n\nWith a body');
  });

  testWidgets('no AI button on reword rows without AI', (tester) async {
    final l = await open(tester);
    await tester.tap(find.text(l.rbCustomize));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButton<RebaseAction>).at(1));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('reword — ').last);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reword-ai-sha1')), findsNothing);
  });

  testWidgets('nothing is drawn over the reword AI button', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      final l = await open(
        tester,
        aiModel: 'm',
        onAiReword: (_, _) async => null,
      );
      await tester.tap(find.text(l.rbCustomize));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButton<RebaseAction>).at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('reword — ').last);
      await tester.pumpAndSettle();
      // The row has its own grip at the start; a second one at the end
      // would sit over the field's button.
      expect(find.byIcon(Icons.drag_handle), findsNothing);
      expect(
        find.byKey(const ValueKey('reword-ai-sha1')).hitTestable(),
        findsOneWidget,
      );
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
