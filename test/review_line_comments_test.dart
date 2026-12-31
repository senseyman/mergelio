import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/forge/review_comments.dart';
import 'package:mergelio/domain/git/diff.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/domain/git/review.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/merge_prediction.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/review.dart';
import 'package:mergelio/state/review_comments.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/diff/line_selection.dart';
import 'package:mergelio/ui/review/review_line_comments.dart';
import 'package:mergelio/ui/review/review_view.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

final _head = 'a' * 40;
final _tip = 'b' * 40;
final _fork = 'f' * 40;
final _refs = ReviewDiffRefs(baseSha: _fork, startSha: _tip, headSha: _head);
const _key = (repoPath: '/repo', number: 7);

const _pr = ReviewPullRequest(
  kind: ForgeKind.github,
  number: 7,
  targetBranch: 'main',
);

final _summary = ReviewSummary(
  baseSha: _tip,
  headSha: _head,
  mergeBase: _fork,
  fromRev: _fork,
  counts: (behind: 0, ahead: 1),
  commits: const [],
  commitsTruncated: false,
  files: const [
    ReviewFile(
      change: CommitFileChange(path: 'lib/a.dart', change: GitChange.modified),
      fingerprint: 'fp',
      adds: 1,
      dels: 1,
    ),
  ],
);

const _diff = FileDiff(
  path: 'lib/a.dart',
  status: GitChange.modified,
  hunks: [
    DiffHunk(
      header: '@@ -10,3 +10,3 @@',
      oldStart: 10,
      newStart: 10,
      lines: [
        DiffLine(type: DiffLineType.context, oldNo: 10, newNo: 10, text: 'a'),
        DiffLine(type: DiffLineType.del, oldNo: 11, text: 'b'),
        DiffLine(type: DiffLineType.add, newNo: 11, text: 'B'),
        DiffLine(type: DiffLineType.context, oldNo: 12, newNo: 12, text: 'c'),
      ],
    ),
  ],
);

PullRequestDetail _detail() => PullRequestDetail(
  request: PullRequest(
    number: 7,
    title: 'Add the thing',
    state: PullRequestState.open,
    author: const ForgeUser(login: 'ann'),
    sourceBranch: 'feature/x',
    targetBranch: 'main',
    headSha: _head,
  ),
);

FakeWritableForge _forge({Set<ReviewDecision>? decisions}) => FakeWritableForge(
  host: _host,
  conversations: {7: const Conversation(entries: [])},
  decisions: decisions,
);

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  FakeWritableForge? forge,
  bool writes = true,
  bool threeDot = true,
  double width = 1200,
  double height = 2000,
  FileDiff diff = _diff,
  void Function(ProviderContainer c)? before,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final f = forge ?? _forge();
  final container = ProviderContainer(
    overrides: [
      reviewMergeForecastProvider.overrideWith((ref, k) async => null),
      reviewSummaryProvider.overrideWith((ref, t) async => _summary),
      reviewFileDiffProvider.overrideWith((ref, k) async => diff),
      reviewPrQueryProvider.overrideWith((ref, t) async => null),
      forgeHostProvider.overrideWith((ref, p) async => _host),
      forgeProvider.overrideWith((ref, p) async => f),
      pullRequestDetailProvider.overrideWith((ref, k) async => _detail()),
      commitCiRunsProvider.overrideWith((ref, k) async => const <CiRun>[]),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          AppSettings(forgeWritesEnabled: writes),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  container.read(reviewTargetProvider.notifier).state = ReviewTarget(
    repoPath: '/repo',
    base: _tip,
    head: _head,
    threeDot: threeDot,
    pullRequest: _pr,
  );
  before?.call(container);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData(extensions: [AppTokens.dark()]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ReviewView()),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

Finder get _handles => find.byType(LineSelectHandle);

/// Presses the gutter of the [i]th diff line.
Future<void> _pick(WidgetTester tester, int i) async {
  await tester.tap(_handles.at(i));
  await tester.pumpAndSettle();
}

Future<void> _write(WidgetTester tester, String text) async {
  await tester.enterText(find.byKey(const ValueKey('rc-editor-field')), text);
  await tester.pump();
  await tester.tap(find.byKey(const ValueKey('rc-editor-save')));
  await tester.pumpAndSettle();
}

Future<void> _drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 10));

PendingReview? _pending(ProviderContainer c) =>
    c.read(pendingReviewProvider(_key));

void main() {
  testWidgets('a picked line offers a comment that goes pending', (
    tester,
  ) async {
    final c = await _pump(tester);

    await _pick(tester, 2);
    expect(find.text('Comment on line 11'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('rc-comment-selection')));
    await tester.pumpAndSettle();
    await _write(tester, 'Why the capital?');

    final p = _pending(c)!;
    expect(p.diff, _refs);
    expect(p.comments.single.body, 'Why the capital?');
    expect(p.comments.single.path, 'lib/a.dart');
    expect(
      p.comments.single.end,
      const DiffAnchor(type: DiffLineType.add, oldPos: 12, newPos: 11),
    );
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('Why the capital?'), findsOneWidget);
    expect(find.text('1 comment pending'), findsOneWidget);
    // The selection is spent once the comment is written.
    expect(find.byKey(const ValueKey('rc-comment-selection')), findsNothing);
  });

  testWidgets('shift-click runs the comment over several lines', (
    tester,
  ) async {
    final c = await _pump(tester);

    await _pick(tester, 1);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await _pick(tester, 3);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);

    expect(find.text('Comment on lines 11–12'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('rc-comment-selection')));
    await tester.pumpAndSettle();
    await _write(tester, 'All of this');

    final d = _pending(c)!.comments.single;
    expect(d.start.type, DiffLineType.del);
    expect(d.end.newLine, 12);
  });

  testWidgets('the line menu opens a comment on that line', (tester) async {
    final c = await _pump(tester);

    await tester.tap(find.text('c'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Comment on this line'));
    await tester.pumpAndSettle();
    await _write(tester, 'Here');

    expect(_pending(c)!.comments.single.end.newLine, 12);
  });

  testWidgets('with writes off no line can be picked to comment', (
    tester,
  ) async {
    await _pump(tester, writes: false);

    expect(_handles, findsNothing);
    await tester.tap(find.text('B'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    expect(find.text('Comment on this line'), findsNothing);
  });

  testWidgets('two dots read lines that are not the request diff', (
    tester,
  ) async {
    await _pump(tester, threeDot: false);

    expect(_handles, findsNothing);
  });

  testWidgets('a pending comment can be edited and deleted', (tester) async {
    final c = await _pump(
      tester,
      before: (c) => c
          .read(pendingReviewProvider(_key).notifier)
          .add(
            _refs,
            path: 'lib/a.dart',
            oldPath: null,
            start: const DiffAnchor(
              type: DiffLineType.add,
              oldPos: 12,
              newPos: 11,
            ),
            end: const DiffAnchor(
              type: DiffLineType.add,
              oldPos: 12,
              newPos: 11,
            ),
            body: 'first',
          ),
    );
    expect(find.text('first'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();
    await _write(tester, 'second');
    expect(_pending(c)!.comments.single.body, 'second');

    await tester.tap(find.byTooltip('Delete'));
    await tester.pumpAndSettle();
    expect(_pending(c), isNull);
    expect(find.byKey(const ValueKey('rc-pending-bar')), findsNothing);
  });

  Future<void> addOne(WidgetTester tester) async {
    await _pick(tester, 2);
    await tester.tap(find.byKey(const ValueKey('rc-comment-selection')));
    await tester.pumpAndSettle();
    await _write(tester, 'Note');
  }

  testWidgets('submitting sends the comments with the decision', (
    tester,
  ) async {
    final forge = _forge();
    final c = await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('rc-summary-field')),
      'Nice',
    );
    await tester.tap(find.byKey(const ValueKey('rc-decision-approve')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();

    final sent = forge.lineReviews.single;
    expect(sent.$1, 7);
    expect(sent.$2, _refs);
    expect(sent.$3.single.body, 'Note');
    expect(sent.$4, ReviewDecision.approve);
    expect(sent.$5, 'Nice');
    expect(_pending(c), isNull);
    expect(find.byType(AlertDialog), findsNothing);
    expect(c.read(toastProvider).last.title, 'Review submitted');
    await _drainToasts(tester);
  });

  testWidgets('a comment review needs no summary', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();

    expect(forge.lineReviews.single.$4, isNull);
    await _drainToasts(tester);
  });

  testWidgets('requesting changes waits for a summary', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rc-decision-requestChanges')));
    await tester.pump();

    final submit = find.byKey(const ValueKey('rc-submit-confirm'));
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    expect(find.text('Requesting changes needs a summary.'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('rc-summary-field')),
      'Fix it',
    );
    await tester.pump();
    expect(tester.widget<FilledButton>(submit).onPressed, isNotNull);
  });

  testWidgets('only the decisions the forge records are offered', (
    tester,
  ) async {
    await _pump(tester, forge: _forge(decisions: {ReviewDecision.approve}));
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('rc-decision-approve')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('rc-decision-requestChanges')),
      findsNothing,
    );
  });

  testWidgets('a refused review keeps the comments and the dialog', (
    tester,
  ) async {
    final forge = _forge()
      ..writeError = const ForgeRejected(422, 'line must be part of the diff');
    final c = await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('rc-summary-field')),
      'Keep me',
    );
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();

    expect(_pending(c)!.comments, hasLength(1));
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Keep me'), findsOneWidget);
    expect(c.read(toastProvider).last.kind, ToastKind.error);
    expect(
      c.read(toastProvider).last.description,
      contains('line must be part of the diff'),
    );
    await _drainToasts(tester);
  });

  testWidgets('comments written on another diff can only be discarded', (
    tester,
  ) async {
    final c = await _pump(
      tester,
      before: (c) => c
          .read(pendingReviewProvider(_key).notifier)
          .add(
            ReviewDiffRefs(baseSha: _fork, startSha: _tip, headSha: 'e' * 40),
            path: 'lib/a.dart',
            oldPath: null,
            start: const DiffAnchor(
              type: DiffLineType.add,
              oldPos: 12,
              newPos: 11,
            ),
            end: const DiffAnchor(
              type: DiffLineType.add,
              oldPos: 12,
              newPos: 11,
            ),
            body: 'old',
          ),
    );

    expect(find.textContaining('another version'), findsOneWidget);
    final submit = find.byKey(const ValueKey('rc-submit'));
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    // Not placed on this diff's lines, where they would sit wrongly.
    expect(find.text('Pending'), findsNothing);
    // Nor can new ones join them.
    expect(_handles, findsNothing);

    await tester.tap(find.byKey(const ValueKey('rc-discard')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Discard'));
    await tester.pumpAndSettle();

    expect(_pending(c), isNull);
    expect(_handles, findsWidgets);
  });

  testWidgets('two dots still send comments written in three', (tester) async {
    await _pump(
      tester,
      threeDot: false,
      before: (c) => c
          .read(pendingReviewProvider(_key).notifier)
          .add(
            _refs,
            path: 'lib/a.dart',
            oldPath: null,
            start: const DiffAnchor(
              type: DiffLineType.add,
              oldPos: 12,
              newPos: 11,
            ),
            end: const DiffAnchor(
              type: DiffLineType.add,
              oldPos: 12,
              newPos: 11,
            ),
            body: 'kept',
          ),
    );

    expect(find.textContaining('another version'), findsNothing);
    final submit = find.byKey(const ValueKey('rc-submit'));
    expect(tester.widget<FilledButton>(submit).onPressed, isNotNull);
  });

  testWidgets('discard asks first', (tester) async {
    final c = await _pump(tester);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-discard')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(_pending(c), isNotNull);
  });

  testWidgets('pending comments outlive the review closing', (tester) async {
    final c = await _pump(tester);
    await addOne(tester);

    c.read(reviewTargetProvider.notifier).state = null;
    await tester.pumpAndSettle();
    c.read(reviewTargetProvider.notifier).state = ReviewTarget(
      repoPath: '/repo',
      base: _tip,
      head: _head,
      pullRequest: _pr,
    );
    await tester.pumpAndSettle();

    expect(find.text('Note'), findsOneWidget);
    expect(find.text('1 comment pending'), findsOneWidget);
  });

  testWidgets('a diff the forge moved says to open the review again', (
    tester,
  ) async {
    final forge = _forge()..writeError = const ForgeDiffMoved();
    final c = await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();

    expect(
      c.read(toastProvider).last.description,
      contains('Open the review again'),
    );
    expect(_pending(c), isNotNull);
    await _drainToasts(tester);
  });

  Future<void> openOn(WidgetTester tester, int line) async {
    await _pick(tester, line);
    await tester.tap(find.byKey(const ValueKey('rc-comment-selection')));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byKey(const ValueKey('rc-editor-field')), text);
    await tester.pump();
  }

  testWidgets('text being written survives rows appearing above it', (
    tester,
  ) async {
    await _pump(tester);
    await openOn(tester, 3);
    await type(tester, 'half written');

    // Picking a line above puts its comment button above the editor.
    await _pick(tester, 0);

    expect(find.byKey(const ValueKey('rc-comment-selection')), findsOneWidget);
    expect(find.text('half written'), findsOneWidget);
  });

  testWidgets('text being written survives scrolling far away and back', (
    tester,
  ) async {
    // A long file, so the editor leaves the list's cache when scrolled.
    final long = FileDiff(
      path: 'lib/a.dart',
      status: GitChange.modified,
      hunks: [
        DiffHunk(
          header: '@@ -1,300 +1,300 @@',
          oldStart: 1,
          newStart: 1,
          lines: [
            for (var i = 1; i <= 300; i++)
              DiffLine(
                type: DiffLineType.context,
                oldNo: i,
                newNo: i,
                text: 'line $i',
              ),
          ],
        ),
      ],
    );
    await _pump(tester, diff: long, height: 700);
    final list = find.byType(Scrollable).first;
    // The file's lines are read once its card comes near the viewport.
    for (var i = 0; i < 20 && _handles.evaluate().isEmpty; i++) {
      await tester.drag(list, const Offset(0, -200));
      await tester.pumpAndSettle();
    }
    await openOn(tester, 0);
    await type(tester, 'half written');
    // A focused field keeps its row alive on its own; one left to look at
    // something else does not.
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();

    await tester.drag(list, const Offset(0, -6000));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rc-editor-field')), findsNothing);
    final field = find.byKey(const ValueKey('rc-editor-field'));
    for (var i = 0; i < 60 && field.evaluate().isEmpty; i++) {
      await tester.drag(list, const Offset(0, 200));
      await tester.pumpAndSettle();
    }

    expect(find.text('half written'), findsOneWidget);
  });

  testWidgets('an edit in progress survives rows appearing above it', (
    tester,
  ) async {
    await _pump(
      tester,
      before: (c) => c
          .read(pendingReviewProvider(_key).notifier)
          .add(
            _refs,
            path: 'lib/a.dart',
            oldPath: null,
            start: const DiffAnchor(
              type: DiffLineType.context,
              oldPos: 12,
              newPos: 12,
            ),
            end: const DiffAnchor(
              type: DiffLineType.context,
              oldPos: 12,
              newPos: 12,
            ),
            body: 'first',
          ),
    );
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();
    await type(tester, 'rewording');

    await _pick(tester, 0);

    expect(find.text('rewording'), findsOneWidget);
  });

  testWidgets('starting another comment asks before dropping written text', (
    tester,
  ) async {
    await _pump(tester);
    await openOn(tester, 3);
    await type(tester, 'keep me');

    await openOn(tester, 0);
    expect(find.text('Discard the comment you are writing?'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.widgetWithText(TextButton, 'Cancel'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('keep me'), findsOneWidget);
    expect(find.text('Comment on line 12'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('rc-comment-selection')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Discard'));
    await tester.pumpAndSettle();
    expect(find.text('keep me'), findsNothing);
    expect(find.text('Comment on line 10'), findsWidgets);
  });

  testWidgets('asking again for the open comment keeps its text', (
    tester,
  ) async {
    await _pump(tester);
    await openOn(tester, 3);
    await type(tester, 'keep me');

    await tester.tap(find.text('c'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Comment on this line'));
    await tester.pumpAndSettle();

    expect(find.text('Discard the comment you are writing?'), findsNothing);
    expect(find.text('keep me'), findsOneWidget);
  });

  testWidgets('discarding the review drops an edit in progress', (
    tester,
  ) async {
    await _pump(
      tester,
      before: (c) => c
          .read(pendingReviewProvider(_key).notifier)
          .add(
            _refs,
            path: 'lib/a.dart',
            oldPath: null,
            start: const DiffAnchor(
              type: DiffLineType.context,
              oldPos: 12,
              newPos: 12,
            ),
            end: const DiffAnchor(
              type: DiffLineType.context,
              oldPos: 12,
              newPos: 12,
            ),
            body: 'first',
          ),
    );
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();
    await type(tester, 'rewording');
    await tester.tap(find.byKey(const ValueKey('rc-discard')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Discard'));
    await tester.pumpAndSettle();

    // Nothing is left to ask about.
    await openOn(tester, 0);
    expect(find.text('Discard the comment you are writing?'), findsNothing);
  });

  testWidgets('an empty editor gives way without asking', (tester) async {
    await _pump(tester);
    await openOn(tester, 3);

    await openOn(tester, 0);

    expect(find.text('Discard the comment you are writing?'), findsNothing);
    expect(find.byKey(const ValueKey('rc-editor-field')), findsOneWidget);
  });

  testWidgets('after an approval stood, a retry is offered as a comment', (
    tester,
  ) async {
    final forge = _forge()
      ..writeError = const ForgeApprovedCommentFailed(ForgeServerFault(500));
    final c = await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rc-decision-approve')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();

    expect(_pending(c), isNotNull);
    RadioListTile<Object?> tile(String k) =>
        tester.widget<RadioListTile<Object?>>(find.byKey(ValueKey(k)));
    final group = tester.widget<RadioGroup<Object?>>(
      find.byWidgetPredicate((w) => w is RadioGroup),
    );
    expect(group.groupValue, tile('rc-decision-comment').value);

    forge.writeError = null;
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();
    expect(forge.lineReviews.single.$4, isNull);
    await _drainToasts(tester);
  });

  void addPending(ProviderContainer c, {String body = 'first'}) => c
      .read(pendingReviewProvider(_key).notifier)
      .add(
        _refs,
        path: 'lib/a.dart',
        oldPath: null,
        start: const DiffAnchor(
          type: DiffLineType.context,
          oldPos: 12,
          newPos: 12,
        ),
        end: const DiffAnchor(
          type: DiffLineType.context,
          oldPos: 12,
          newPos: 12,
        ),
        body: body,
      );

  ReviewTarget target({bool threeDot = true}) => ReviewTarget(
    repoPath: '/repo',
    base: _tip,
    head: _head,
    threeDot: threeDot,
    pullRequest: _pr,
  );

  testWidgets('submitting asks before dropping an unsaved edit', (
    tester,
  ) async {
    final forge = _forge();
    final c = await _pump(tester, forge: forge, before: addPending);
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();
    await type(tester, 'better wording');

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    expect(
      find.text('Submit without the comment you are writing?'),
      findsOneWidget,
    );
    await tester.tap(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.widgetWithText(TextButton, 'Cancel'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('rc-submit-confirm')), findsNothing);
    expect(find.text('better wording'), findsOneWidget);
    expect(_pending(c)!.comments.single.body, 'first');
  });

  testWidgets('switching to two dots and back keeps the text being written', (
    tester,
  ) async {
    final c = await _pump(tester);
    await openOn(tester, 3);
    await type(tester, 'half written');

    c.read(reviewTargetProvider.notifier).state = target(threeDot: false);
    await tester.pumpAndSettle();
    c.read(reviewTargetProvider.notifier).state = target();
    await tester.pumpAndSettle();

    expect(find.text('half written'), findsOneWidget);
  });

  testWidgets('closing and reopening the review keeps the text being written', (
    tester,
  ) async {
    final c = await _pump(tester);
    await openOn(tester, 3);
    await type(tester, 'half written');

    c.read(reviewTargetProvider.notifier).state = null;
    await tester.pumpAndSettle();
    c.read(reviewTargetProvider.notifier).state = target();
    await tester.pumpAndSettle();

    expect(find.text('half written'), findsOneWidget);
  });

  testWidgets('a whitespace change to a pending comment counts as a change', (
    tester,
  ) async {
    await _pump(tester, before: addPending);
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();
    await type(tester, 'first\n');

    await openOn(tester, 0);

    expect(find.text('Discard the comment you are writing?'), findsOneWidget);
  });

  testWidgets('a diff the forge moved closes the dialog and stops sending', (
    tester,
  ) async {
    final forge = _forge()..writeError = const ForgeDiffMoved();
    final c = await _pump(tester, forge: forge);
    await addOne(tester);

    await tester.tap(find.byKey(const ValueKey('rc-submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rc-submit-confirm')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('rc-submit-confirm')), findsNothing);
    expect(_pending(c), isNotNull);
    expect(find.textContaining('another version'), findsOneWidget);
    final submit = find.byKey(const ValueKey('rc-submit'));
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    expect(_handles, findsNothing);
    await _drainToasts(tester);
  });

  testWidgets('text written on an older diff is not placed on this one', (
    tester,
  ) async {
    await _pump(
      tester,
      before: (c) => c.read(reviewCommentEditorProvider(_key).notifier).state =
          CommentEditing.lines(
            ReviewDiffRefs(baseSha: _fork, startSha: _tip, headSha: 'e' * 40),
            const DiffLineSelection(
              path: 'lib/a.dart',
              hunkIndex: 0,
              anchor: 3,
              focus: 3,
            ),
          ).withText('old text'),
    );

    expect(find.byKey(const ValueKey('rc-editor-field')), findsNothing);
    // Nor does it hold up a comment on this diff.
    await openOn(tester, 0);
    expect(find.text('Discard the comment you are writing?'), findsNothing);
    expect(find.byKey(const ValueKey('rc-editor-field')), findsOneWidget);
  });

  testWidgets('commenting from the line menu picks that line', (tester) async {
    final c = await _pump(tester);
    await _pick(tester, 0);
    expect(find.byKey(const ValueKey('rc-comment-selection')), findsOneWidget);

    await tester.tap(find.text('c'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Comment on this line'));
    await tester.pumpAndSettle();

    final sel = c.read(reviewLineSelectionProvider)!;
    expect((sel.start, sel.end), (3, 3));
    expect(find.byKey(const ValueKey('rc-comment-selection')), findsNothing);
  });

  group('why lines cannot be commented on', () {
    final why = find.byKey(const ValueKey('rc-why-not'));

    testWidgets('says forge actions are off', (tester) async {
      await _pump(tester, writes: false);

      expect(why, findsOneWidget);
      expect(
        find.descendant(of: why, matching: find.textContaining('are off')),
        findsOneWidget,
      );
    });

    testWidgets('says two dots are not the request diff', (tester) async {
      await _pump(tester, threeDot: false);

      expect(
        find.descendant(
          of: why,
          matching: find.textContaining('Since branch point'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('says the token can only read', (tester) async {
      await _pump(
        tester,
        forge: FakeWritableForge(
          host: _host,
          conversations: {7: const Conversation(entries: [])},
          access: const WriteReadOnly('repo'),
        ),
      );

      expect(
        find.descendant(of: why, matching: find.textContaining('“repo”')),
        findsOneWidget,
      );
    });

    testWidgets('is absent when lines can be commented on', (tester) async {
      await _pump(tester);

      expect(why, findsNothing);
    });

    testWidgets('is absent in a plain branch review', (tester) async {
      await _pump(
        tester,
        writes: false,
        before: (c) => c.read(reviewTargetProvider.notifier).state =
            ReviewTarget(repoPath: '/repo', base: _tip, head: _head),
      );

      expect(why, findsNothing);
    });

    testWidgets('leaves stale comments to the bar, which says it', (
      tester,
    ) async {
      await _pump(
        tester,
        before: (c) => c
            .read(pendingReviewProvider(_key).notifier)
            .add(
              ReviewDiffRefs(baseSha: _fork, startSha: _tip, headSha: 'e' * 40),
              path: 'lib/a.dart',
              oldPath: null,
              start: const DiffAnchor(
                type: DiffLineType.add,
                oldPos: 12,
                newPos: 11,
              ),
              end: const DiffAnchor(
                type: DiffLineType.add,
                oldPos: 12,
                newPos: 11,
              ),
              body: 'old',
            ),
      );

      expect(why, findsNothing);
      expect(find.textContaining('another version'), findsOneWidget);
    });
  });

  group('hovering a line number', () {
    final plus = find.byKey(const ValueKey('rc-hover-add'));

    Future<TestGesture> hover(WidgetTester tester, Finder at) async {
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(tester.getCenter(at));
      await tester.pump();
      return mouse;
    }

    testWidgets('shows a plus on that line only', (tester) async {
      await _pump(tester);
      expect(plus, findsNothing);

      final mouse = await hover(tester, _handles.at(2));
      expect(plus, findsOneWidget);
      expect(
        find.descendant(of: _handles.at(2), matching: plus),
        findsOneWidget,
      );

      await mouse.moveTo(const Offset(1, 1));
      await tester.pump();
      expect(plus, findsNothing);
    });

    testWidgets('pressing the plus picks the line', (tester) async {
      final c = await _pump(tester);
      await hover(tester, _handles.at(2));

      await tester.tap(plus);
      await tester.pumpAndSettle();

      final sel = c.read(reviewLineSelectionProvider)!;
      expect((sel.start, sel.end), (2, 2));
    });

    testWidgets('shows nothing where lines cannot be commented on', (
      tester,
    ) async {
      await _pump(tester, writes: false);

      await hover(tester, find.text('B'));

      expect(plus, findsNothing);
    });
  });

  for (final width in [336.0, 520.0]) {
    testWidgets('lays out without overflow at ${width}px', (tester) async {
      await _pump(tester, width: width);
      await addOne(tester);
      await _pick(tester, 1);
      await tester.tap(find.byKey(const ValueKey('rc-comment-selection')));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }
}
