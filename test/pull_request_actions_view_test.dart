import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/forge_server.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/merge_prediction.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/review.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/review/pull_request_composer.dart';
import 'package:mergelio/ui/review/review_view.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

final _head = 'a' * 40;
final _base = 'b' * 40;

const _pr = ReviewPullRequest(
  kind: ForgeKind.github,
  number: 7,
  targetBranch: 'main',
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

final _summary = ReviewSummary(
  baseSha: _base,
  headSha: _head,
  mergeBase: 'm' * 40,
  fromRev: 'm' * 40,
  counts: (behind: 0, ahead: 1),
  commits: [
    Commit(
      sha: 'c' * 40,
      message: 'Add the widget',
      author: 'Ana',
      authorEmail: 'a@e.com',
      date: DateTime(2026, 10, 1),
    ),
  ],
  commitsTruncated: false,
  files: const [],
);

final _conversation = Conversation(
  entries: [
    ConversationEntry.comment(
      ForgeComment(
        id: '1',
        author: const ForgeUser(login: 'carol'),
        createdAt: DateTime(2026, 10, 2),
        body: 'Looks reasonable.',
      ),
    ),
    ConversationEntry.thread(
      id: '555',
      path: 'lib/a.dart',
      line: 3,
      comments: [
        ForgeComment(
          id: '555',
          author: const ForgeUser(login: 'dan'),
          createdAt: DateTime(2026, 10, 3),
          body: 'Why this name?',
        ),
      ],
    ),
  ],
);

FakeWritableForge _forge({
  ForgeWriteAccess access = const WriteAllowed(confirmed: true),
  Set<ReviewDecision>? decisions,
}) => FakeWritableForge(
  host: _host,
  conversations: {7: _conversation},
  access: access,
  decisions: decisions,
);

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required FakeForge forge,
  bool writes = true,
}) async {
  tester.view.physicalSize = const Size(1200, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final container = ProviderContainer(
    overrides: [
      reviewMergeForecastProvider.overrideWith((ref, k) async => null),
      reviewSummaryProvider.overrideWith((ref, t) async => _summary),
      reviewFileDiffProvider.overrideWith((ref, k) async => null),
      reviewPrQueryProvider.overrideWith((ref, t) async => null),
      forgeHostProvider.overrideWith((ref, p) async => _host),
      forgeProvider.overrideWith((ref, p) async => forge),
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
    base: _base,
    head: _head,
    pullRequest: _pr,
  );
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

/// Lets a toast's dismiss timer run out, so none is left pending when the
/// test ends.
Future<void> _drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 10));

final _field = find.byKey(const ValueKey('fw-composer-field'));

ButtonStyleButton _button(WidgetTester tester, String label) =>
    tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text(label),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ),
    );

bool _enabled(WidgetTester tester, String label) =>
    _button(tester, label).onPressed != null;

void main() {
  testWidgets('switched off: the reason shows, nothing can be sent, and '
      'the token is never asked about', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge, writes: false);

    expect(
      find.descendant(
        of: find.byType(PullRequestComposer),
        matching: find.textContaining('Actions on the forge are off'),
      ),
      findsOneWidget,
    );
    expect(_enabled(tester, 'Comment'), isFalse);
    expect(_enabled(tester, 'Approve'), isFalse);
    expect(find.text('Reply'), findsNothing);
    expect(forge.writeAccessCalls, 0);
  });

  testWidgets('a comment is posted, the field clears and the conversation '
      'is read again', (tester) async {
    final forge = _forge();
    final c = await _pump(tester, forge: forge);
    expect(forge.conversationCalls, 1);

    await tester.enterText(_field, 'Ship it');
    await tester.pump();
    await tester.tap(find.text('Comment'));
    await tester.pumpAndSettle();

    expect(forge.comments, [(7, 'Ship it')]);
    expect(tester.widget<TextField>(_field).controller!.text, isEmpty);
    expect(forge.conversationCalls, 2);
    expect(c.read(toastProvider).last.title, 'Comment posted');
    await _drainToasts(tester);
  });

  testWidgets('a comment needs text; an approval does not', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge);

    expect(_enabled(tester, 'Comment'), isFalse);
    expect(_enabled(tester, 'Request changes'), isFalse);
    expect(_enabled(tester, 'Approve'), isTrue);

    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    expect(forge.reviews, [(7, ReviewDecision.approve, _head, '')]);
    expect(forge.comments, isEmpty);
    await _drainToasts(tester);
  });

  testWidgets('requesting changes sends the text with the verdict', (
    tester,
  ) async {
    final forge = _forge();
    await _pump(tester, forge: forge);

    await tester.enterText(_field, 'Rename it');
    await tester.pump();
    await tester.tap(find.text('Request changes'));
    await tester.pumpAndSettle();

    expect(forge.reviews, [
      (7, ReviewDecision.requestChanges, _head, 'Rename it'),
    ]);
    await _drainToasts(tester);
  });

  testWidgets('a forge without "request changes" does not offer it', (
    tester,
  ) async {
    await _pump(
      tester,
      forge: _forge(decisions: const {ReviewDecision.approve}),
    );

    expect(find.text('Request changes'), findsNothing);
    expect(find.text('Approve'), findsOneWidget);
  });

  testWidgets('a read-only token names the scope it lacks', (tester) async {
    await _pump(tester, forge: _forge(access: const WriteReadOnly('repo')));

    expect(
      find.descendant(
        of: find.byType(PullRequestComposer),
        matching: find.textContaining('“repo”'),
      ),
      findsOneWidget,
    );
    expect(_enabled(tester, 'Approve'), isFalse);
    expect(find.text('Reply'), findsNothing);
  });

  testWidgets('no token says where to add one', (tester) async {
    await _pump(tester, forge: _forge(access: const WriteNoToken()));

    expect(
      find.descendant(
        of: find.byType(PullRequestComposer),
        matching: find.textContaining('Add a GitHub token'),
      ),
      findsOneWidget,
    );
    expect(_enabled(tester, 'Approve'), isFalse);
  });

  testWidgets('a refusal keeps the text and says why', (tester) async {
    final forge = _forge()
      ..writeError = const ForgeRejected(422, 'Can not approve your own');
    final c = await _pump(tester, forge: forge);

    await tester.enterText(_field, 'LGTM');
    await tester.pump();
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    final toast = c.read(toastProvider).last;
    expect(toast.kind, ToastKind.error);
    expect(toast.description, contains('Can not approve your own'));
    expect(tester.widget<TextField>(_field).controller!.text, 'LGTM');
    expect(forge.conversationCalls, 1);
    await _drainToasts(tester);
  });

  testWidgets('a refused argument reads as a failed write', (tester) async {
    final forge = _forge()..writeError = ArgumentError('bad');
    final c = await _pump(tester, forge: forge);

    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    expect(c.read(toastProvider).last.kind, ToastKind.error);
    expect(_enabled(tester, 'Approve'), isTrue);
    await _drainToasts(tester);
  });

  testWidgets('a forbidden write asks about the token again', (tester) async {
    final forge = _forge()..writeError = const ForgeForbidden();
    await _pump(tester, forge: forge);
    expect(forge.writeAccessCalls, 1);

    forge.access = const WriteReadOnly('repo');
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    expect(forge.writeAccessCalls, 2);
    expect(
      find.descendant(
        of: find.byType(PullRequestComposer),
        matching: find.textContaining('“repo”'),
      ),
      findsOneWidget,
    );
    await _drainToasts(tester);
  });

  testWidgets('nothing can be sent twice while a write is under way', (
    tester,
  ) async {
    final forge = _forge()..writeGate = Completer<void>();
    await _pump(tester, forge: forge);

    await tester.tap(find.text('Approve'));
    await tester.pump();
    expect(_enabled(tester, 'Approve'), isFalse);

    forge.writeGate!.complete();
    await tester.pumpAndSettle();
    expect(_enabled(tester, 'Approve'), isTrue);
    expect(forge.reviews, hasLength(1));
    await _drainToasts(tester);
  });

  testWidgets('a reply goes to its thread', (tester) async {
    final forge = _forge();
    final c = await _pump(tester, forge: forge);

    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('fw-reply-field-555')),
      'Matches the spec',
    );
    await tester.pump();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(forge.replies, [(7, '555', 'Matches the spec')]);
    expect(forge.conversationCalls, 2);
    expect(find.byKey(const ValueKey('fw-reply-field-555')), findsNothing);
    expect(c.read(toastProvider).last.title, 'Reply posted');
    await _drainToasts(tester);
  });

  testWidgets('a refused reply stays open with its text', (tester) async {
    final forge = _forge()..writeError = const ForgeRejected(422, 'Locked');
    await _pump(tester, forge: forge);
    final reply = find.byKey(const ValueKey('fw-reply-field-555'));

    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    await tester.enterText(reply, 'Matches the spec');
    await tester.pump();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<TextField>(reply).controller!.text,
      'Matches the spec',
    );
    await _drainToasts(tester);
  });

  testWidgets('a reply can be put away unsent', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge);

    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('fw-reply-field-555')), findsNothing);
    expect(forge.replies, isEmpty);
  });

  testWidgets('a plain comment offers no reply', (tester) async {
    await _pump(tester, forge: _forge());

    // One thread in the fixture, so one reply button.
    expect(find.text('Reply'), findsOneWidget);
  });

  for (final width in [336.0, 800.0]) {
    testWidgets('the composer fits at $width px', (tester) async {
      await _pump(tester, forge: _forge());
      tester.view.physicalSize = Size(width, 2000);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a failed access check is tried again on refresh', (
    tester,
  ) async {
    final forge = _forge()..accessError = const ForgeOffline('down');
    await _pump(tester, forge: forge);
    expect(_enabled(tester, 'Approve'), isFalse);
    expect(forge.writeAccessCalls, 1);

    forge.accessError = null;
    await tester.tap(find.byTooltip('Refresh conversation'));
    await tester.pumpAndSettle();

    expect(forge.writeAccessCalls, 2);
    expect(_enabled(tester, 'Approve'), isTrue);
  });

  testWidgets('a failed refresh keeps the comment being written', (
    tester,
  ) async {
    final forge = _forge();
    await _pump(tester, forge: forge);

    await tester.enterText(_field, 'Half a thought');
    await tester.pump();
    forge.conversationError = const ForgeOffline('down');
    await tester.tap(find.byTooltip('Refresh conversation'));
    await tester.pumpAndSettle();

    expect(tester.widget<TextField>(_field).controller!.text, 'Half a thought');
  });

  testWidgets('a reply being written stays with its thread when the '
      'conversation changes around it', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge);

    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('fw-reply-field-555')),
      'For 555',
    );
    // An earlier thread appears, ahead of the one being replied to.
    forge.conversations[7] = Conversation(
      entries: [
        ConversationEntry.thread(
          id: '444',
          path: 'lib/b.dart',
          line: 1,
          comments: [
            ForgeComment(
              id: '444',
              author: const ForgeUser(login: 'eve'),
              createdAt: DateTime(2026, 10, 1),
              body: 'Earlier',
            ),
          ],
        ),
        ..._conversation.entries,
      ],
    );
    await tester.tap(find.byTooltip('Refresh conversation'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('fw-reply-field-444')), findsNothing);
    final field = find.byKey(const ValueKey('fw-reply-field-555'));
    expect(tester.widget<TextField>(field).controller!.text, 'For 555');
  });

  testWidgets('a write with no answer warns it may have been posted and '
      'shows the conversation again', (tester) async {
    final forge = _forge()..writeError = const ForgeOffline('timed out');
    final c = await _pump(tester, forge: forge);

    await tester.enterText(_field, 'Ship it');
    await tester.pump();
    await tester.tap(find.text('Comment'));
    await tester.pumpAndSettle();

    expect(c.read(toastProvider).last.description, contains('may have'));
    expect(forge.conversationCalls, 2);
    expect(tester.widget<TextField>(_field).controller!.text, 'Ship it');
    await _drainToasts(tester);
  });

  testWidgets('an approval whose comment was refused says it went through, '
      'shows it and keeps the text', (tester) async {
    final forge = _forge()
      ..writeError = const ForgeApprovedCommentFailed(
        ForgeRejected(422, 'note is too long'),
      );
    final c = await _pump(tester, forge: forge);

    await tester.enterText(_field, 'LGTM');
    await tester.pump();
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    final toast = c.read(toastProvider).last;
    expect(toast.title, 'Approved');
    expect(toast.description, contains('note is too long'));
    expect(forge.conversationCalls, 2);
    expect(tester.widget<TextField>(_field).controller!.text, 'LGTM');
    await _drainToasts(tester);
  });

  testWidgets('an unexpected failure still frees the composer', (tester) async {
    final forge = _forge()..writeError = StateError('boom');
    final c = await _pump(tester, forge: forge);

    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    expect(c.read(toastProvider).last.kind, ToastKind.error);
    expect(_enabled(tester, 'Approve'), isTrue);
    await _drainToasts(tester);
  });

  testWidgets('an unexpected failure still frees a reply', (tester) async {
    final forge = _forge()..writeError = StateError('boom');
    await _pump(tester, forge: forge);
    final reply = find.byKey(const ValueKey('fw-reply-field-555'));

    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    await tester.enterText(reply, 'x');
    await tester.pump();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(tester.widget<TextField>(reply).enabled, isTrue);
    await _drainToasts(tester);
  });

  for (final (name, writes, access) in [
    ('switched off', false, const WriteAllowed(confirmed: true)),
    ('read-only', true, const WriteReadOnly('repo') as ForgeWriteAccess),
  ]) {
    testWidgets('a write is refused at the gate itself when $name, '
        'whoever calls it', (tester) async {
      final forge = _forge(access: access);
      final c = await _pump(tester, forge: forge, writes: writes);
      late WidgetRef captured;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Consumer(
              builder: (context, ref, _) {
                captured = ref;
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      var called = false;

      final ok = await runForgeWrite(
        captured,
        l: lookupAppLocalizations(const Locale('en')),
        key: (repoPath: '/repo', number: 7, head: _head),
        server: kGithubCloud,
        done: (_) => 'done',
        write: (_) async => called = true,
      );

      expect(ok, isFalse);
      expect(called, isFalse);
      expect(c.read(toastProvider).last.kind, ToastKind.error);
      await _drainToasts(tester);
    });
  }

  testWidgets('closing the review while a comment is under way does not '
      'fail once the forge answers', (tester) async {
    final forge = _forge()..writeGate = Completer<void>();
    final c = await _pump(tester, forge: forge);

    await tester.enterText(_field, 'Ship it');
    await tester.pump();
    await tester.tap(find.text('Comment'));
    await tester.pump();
    c.read(reviewTargetProvider.notifier).state = null;
    await tester.pumpAndSettle();

    forge.writeGate!.complete();
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(forge.comments, [(7, 'Ship it')]);
    expect(c.read(toastProvider).last.title, 'Comment posted');
    await _drainToasts(tester);
  });
}
