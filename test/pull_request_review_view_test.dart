import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/ci_log.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/domain/git/review.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/domain/git/merge_prediction.dart';
import 'package:mergelio/state/merge_prediction.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/review.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/review/review_view.dart';
import 'package:mergelio/ui/workspace/forge_presentation.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

final _head = 'a' * 40;
final _base = 'b' * 40;

ReviewTarget _target({ReviewPullRequest? pr = _pr}) =>
    ReviewTarget(repoPath: '/repo', base: _base, head: _head, pullRequest: pr);

const _pr = ReviewPullRequest(
  kind: ForgeKind.github,
  number: 7,
  targetBranch: 'main',
);

PullRequestDetail _detail({String body = '## Why\n\nBecause it helps.'}) =>
    PullRequestDetail(
      request: PullRequest(
        number: 7,
        title: 'Add the thing',
        state: PullRequestState.open,
        author: const ForgeUser(login: 'ann'),
        sourceBranch: 'feature/x',
        targetBranch: 'main',
        headSha: _head,
      ),
      body: body,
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
  files: const [
    ReviewFile(
      change: CommitFileChange(path: 'lib/a.dart', change: GitChange.added),
      fingerprint: 'fp',
      adds: 1,
    ),
  ],
);

Conversation _conversation({String body = 'Looks reasonable.'}) => Conversation(
  entries: [
    ConversationEntry.comment(
      ForgeComment(
        id: '1',
        author: const ForgeUser(login: 'carol'),
        createdAt: DateTime(2026, 10, 2),
        body: body,
      ),
    ),
  ],
);

FakeForge _forge({Conversation? conversation}) =>
    FakeForge(host: _host, conversations: {7: conversation ?? _conversation()});

class _Seen {
  final details = <PullRequestKey>[];
  final checks = <ReviewChecksKey>[];
  final launched = <Uri>[];
  final forecasts = <ReviewForecastKey>[];
  late ProviderContainer container;
}

Future<_Seen> _pump(
  WidgetTester tester, {
  ReviewTarget? target,
  Future<PullRequestDetail?> Function()? detail,
  Future<ChecksSummary?> Function()? checks,
  double width = 1200,
  bool settle = true,
  bool onForge = true,
  FakeForge? forge,
  ReviewPullRequestSections? sections,
  MergePrediction? forecast,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final seen = _Seen();
  final container = ProviderContainer(
    overrides: [
      reviewSummaryProvider.overrideWith((ref, t) async => _summary),
      reviewFileDiffProvider.overrideWith((ref, k) async => null),
      reviewPrQueryProvider.overrideWith((ref, t) async => null),
      forgeHostProvider.overrideWith((ref, p) async => onForge ? _host : null),
      forgeTokenProvider.overrideWith((ref, p) async => null),
      forgeProvider.overrideWith((ref, p) async => forge),
      pullRequestDetailProvider.overrideWith((ref, k) async {
        seen.details.add(k);
        return (detail ?? () async => _detail())();
      }),
      commitCiRunsProvider.overrideWith((ref, k) async {
        seen.checks.add((repoPath: k.repo, sha: k.sha));
        return runsFromSummary(
          await (checks ??
              () async => ChecksSummary.from(const [
                CheckRun(name: 'build', state: CheckState.success),
                CheckRun(
                  name: 'lint',
                  state: CheckState.failure,
                  detailsHint: '3 problems',
                ),
              ]))(),
        );
      }),
      reviewMergeForecastProvider.overrideWith((ref, k) async {
        seen.forecasts.add(k);
        return forecast;
      }),
      jobLogProvider.overrideWith(
        (ref, k) async => const CiLogView([
          CiLogLine([CiLogSpan('lint said no')]),
        ]),
      ),
      forgeLaunchUrlProvider.overrideWithValue((uri) async {
        seen.launched.add(uri);
        return true;
      }),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          const AppSettings(),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  container.read(reviewTargetProvider.notifier).state = target ?? _target();
  if (sections != null) {
    final t = target ?? _target();
    container
            .read(
              reviewPullRequestSectionsProvider((
                repoPath: t.repoPath,
                number: t.pullRequest!.number,
                head: t.head,
              )).notifier,
            )
            .state =
        sections;
  }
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
  if (settle) await tester.pumpAndSettle();
  seen.container = container;
  return seen;
}

void main() {
  testWidgets('names the sides after the request', (tester) async {
    await _pump(tester);
    expect(find.text('main'), findsWidgets);
    // The header pill and the request's own heading.
    expect(find.text('#7'), findsNWidgets(2));
    expect(find.textContaining('main...#7'), findsOneWidget);
  });

  testWidgets('shows the title, author and description rendered', (
    tester,
  ) async {
    final seen = await _pump(tester);

    expect(find.text('Add the thing'), findsOneWidget);
    expect(find.textContaining('ann'), findsWidgets);
    // Rendered, not source: the heading marker is gone.
    expect(find.text('Why'), findsOneWidget);
    expect(find.textContaining('## Why'), findsNothing);
    expect(find.text('Because it helps.'), findsOneWidget);
    expect(seen.details, [(repoPath: '/repo', number: 7, head: _head)]);
    // The diff below is still there.
    expect(find.text('Add the widget'), findsOneWidget);
  });

  testWidgets('lists every CI job for the reviewed commit', (tester) async {
    final seen = await _pump(tester);

    expect(seen.checks, [(repoPath: '/repo', sha: _head)]);
    expect(find.text('build'), findsOneWidget);
    expect(find.text('lint'), findsOneWidget);
    expect(find.text('3 problems'), findsOneWidget);
  });

  testWidgets('a request that would conflict says so, checked locally', (
    tester,
  ) async {
    final seen = await _pump(
      tester,
      forecast: const MergePrediction(conflicts: ['lib/a.dart']),
    );

    expect(
      find.text('Merging into main would conflict in 1 file (checked locally)'),
      findsOneWidget,
    );
    expect(seen.forecasts.single.head, _head);
    expect(find.byTooltip('lib/a.dart'), findsOneWidget);
  });

  testWidgets('a request that merges cleanly says so', (tester) async {
    await _pump(tester, forecast: const MergePrediction(conflicts: []));
    expect(
      find.text('Merges cleanly into main (checked locally)'),
      findsOneWidget,
    );
  });

  testWidgets('no prediction, no line', (tester) async {
    await _pump(tester);
    expect(find.textContaining('checked locally'), findsNothing);
  });

  testWidgets('a job opens its log from the review', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('lint'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.textContaining('lint said no', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('no job count is claimed before CI has answered', (tester) async {
    final never = Completer<ChecksSummary?>();
    tester.view.physicalSize = const Size(1200, 900);
    await _pump(tester, checks: () => never.future, settle: false);
    await tester.pump();
    await tester.pump();

    expect(find.text('CHECKS'), findsOneWidget);
    expect(find.textContaining('CHECKS ('), findsNothing);
  });

  testWidgets('switching the diff mode keeps sections as they were', (
    tester,
  ) async {
    await _pump(tester);
    await tester.tap(find.text('DESCRIPTION'));
    await tester.pumpAndSettle();
    expect(find.text('Because it helps.'), findsNothing);

    await tester.tap(find.text('Tip to tip'));
    await tester.pumpAndSettle();

    expect(find.text('Because it helps.'), findsNothing);
    expect(find.textContaining('main..#7'), findsOneWidget);
  });

  testWidgets('a commit with no CI says so', (tester) async {
    await _pump(
      tester,
      checks: () async => const ChecksSummary(overall: ChecksOverall.none),
    );
    expect(find.text('No checks reported for this commit'), findsOneWidget);
  });

  testWidgets('an empty description says so rather than showing nothing', (
    tester,
  ) async {
    await _pump(tester, detail: () async => _detail(body: '  \n'));
    expect(find.text('No description provided.'), findsOneWidget);
  });

  testWidgets('a forge failure costs the header, not the diff', (tester) async {
    await _pump(tester, detail: () async => throw const ForgeOffline('x'));

    expect(find.text('Could not reach GitHub.'), findsOneWidget);
    expect(find.text('Add the widget'), findsOneWidget);
  });

  testWidgets('unreadable CI costs the job list, not the description', (
    tester,
  ) async {
    await _pump(tester, checks: () async => throw const ForgeOffline('x'));

    expect(find.text('Could not reach GitHub.'), findsOneWidget);
    expect(find.text('Because it helps.'), findsOneWidget);
  });

  testWidgets('says when the request has moved past what is shown', (
    tester,
  ) async {
    await _pump(
      tester,
      detail: () async {
        final d = _detail();
        return d.copyWith(request: d.request.copyWith(headSha: 'f' * 40));
      },
    );
    expect(
      find.text(
        'The request has new commits since this review opened. Open it again to see them.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('the moved note stays away while the request is where shown', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.textContaining('has new commits'), findsNothing);
  });

  testWidgets('opening the request again reads it again', (tester) async {
    var round = 0;
    final seen = await _pump(
      tester,
      detail: () async {
        round++;
        final d = _detail();
        return d.copyWith(
          request: d.request.copyWith(
            title: 'Round $round',
            headSha: round == 1 ? _head : 'f' * 40,
          ),
        );
      },
    );
    expect(find.text('Round 1'), findsOneWidget);

    // Reviewing it again from the sidebar fetched the new head.
    seen.container.read(reviewTargetProvider.notifier).state = ReviewTarget(
      repoPath: '/repo',
      base: _base,
      head: 'f' * 40,
      pullRequest: _pr,
    );
    await tester.pumpAndSettle();

    expect(find.text('Round 2'), findsOneWidget);
    expect(find.textContaining('has new commits'), findsNothing);
  });

  testWidgets('says when the request now targets another branch', (
    tester,
  ) async {
    await _pump(
      tester,
      detail: () async {
        final d = _detail();
        return d.copyWith(
          request: d.request.copyWith(targetBranch: 'release/2.x'),
        );
      },
    );
    expect(
      find.text(
        'The request now targets release/2.x; this review reads it against main. Open it again to compare with release/2.x.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a repository no longer on a forge claims nothing about it', (
    tester,
  ) async {
    await _pump(
      tester,
      onForge: false,
      detail: () async => null,
      checks: () async => null,
    );

    expect(
      find.text(
        'Mergelio could not read this request: origin is no longer on a forge it recognises.',
      ),
      findsOneWidget,
    );
    expect(find.text('No description provided.'), findsNothing);
    expect(find.text('No checks reported for this commit'), findsNothing);
    // The local diff is still there.
    expect(find.text('Add the widget'), findsOneWidget);
  });

  testWidgets('screen readers hear each job with its outcome', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(tester);

    expect(find.bySemanticsLabel('lint, Failed'), findsOneWidget);
    expect(find.bySemanticsLabel('build, Passed'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('section toggles are announced as buttons with their state', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _pump(tester);

    final node = tester.getSemantics(find.bySemanticsLabel('DESCRIPTION'));
    expect(
      node,
      matchesSemantics(
        label: 'DESCRIPTION',
        isButton: true,
        hasToggledState: true,
        isToggled: true,
        hasTapAction: true,
        isFocusable: true,
        hasFocusAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('opens the request in the browser by its number', (tester) async {
    final seen = await _pump(tester);

    await tester.tap(find.text('Open in browser'));
    await tester.pumpAndSettle();

    expect(seen.launched.single.toString(), 'https://github.com/o/r/pull/7');
  });

  testWidgets('a plain branch review asks the forge nothing', (tester) async {
    final seen = await _pump(tester, target: _target(pr: null));

    expect(seen.details, isEmpty);
    expect(seen.checks, isEmpty);
    expect(find.text('Add the thing'), findsNothing);
  });

  for (final width in [336.0, 520.0, 900.0]) {
    testWidgets('lays out without overflow at ${width}px', (tester) async {
      await _pump(
        tester,
        width: width,
        detail: () async => _detail(body: 'A long line ' * 40)
            .copyWith(request: _detail().request.copyWith(title: 'T ' * 60)),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('lint'), findsOneWidget);
    });
  }

  testWidgets(
    'conversation section lists the discussion under the description',
    (tester) async {
      await _pump(tester, forge: _forge());

      expect(find.text('CONVERSATION (1)'), findsOneWidget);
      expect(find.text('Looks reasonable.'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Looks reasonable.')).dy,
        greaterThan(tester.getTopLeft(find.text('Because it helps.')).dy),
      );
    },
  );

  testWidgets('collapsing and reopening does not read the forge again', (
    tester,
  ) async {
    final forge = _forge();
    await _pump(tester, forge: forge);
    expect(forge.conversationCalls, 1);

    await tester.tap(find.text('CONVERSATION (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Looks reasonable.'), findsNothing);

    await tester.tap(find.text('CONVERSATION (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Looks reasonable.'), findsOneWidget);
    expect(forge.conversationCalls, 1);
  });

  testWidgets('collapsing during the first read still shows the count once '
      'it lands', (tester) async {
    final forge = _forge()..conversationGate = Completer<void>();
    await _pump(tester, forge: forge, settle: false);
    await tester.pump();
    expect(forge.conversationCalls, 1);

    await tester.tap(find.text('CONVERSATION'));
    await tester.pump();
    forge.conversationGate!.complete();
    await tester.pumpAndSettle();

    expect(find.text('CONVERSATION (1)'), findsOneWidget);
    expect(find.text('Looks reasonable.'), findsNothing);
    expect(forge.conversationCalls, 1);
  });

  testWidgets('the conversation count includes every reply in a thread', (
    tester,
  ) async {
    ForgeComment reply(String id) => ForgeComment(
      id: id,
      author: const ForgeUser(login: 'dan'),
      createdAt: DateTime(2026, 10, 3),
      body: 'reply $id',
    );
    final forge = _forge(
      conversation: Conversation(
        entries: [
          ..._conversation().entries,
          ConversationEntry.thread(
            id: 't',
            path: 'lib/a.dart',
            line: 3,
            comments: [reply('2'), reply('3')],
          ),
        ],
      ),
    );
    await _pump(tester, forge: forge);

    expect(find.text('CONVERSATION (3)'), findsOneWidget);
  });

  testWidgets('conversation refresh waits for the read under way', (
    tester,
  ) async {
    final forge = _forge()..conversationGate = Completer<void>();
    await _pump(tester, forge: forge, settle: false);
    await tester.pump();
    expect(forge.conversationCalls, 1);

    await tester.tap(find.byTooltip('Refresh conversation'));
    await tester.pump();
    expect(forge.conversationCalls, 1);

    forge.conversationGate!.complete();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Refresh conversation'));
    await tester.pumpAndSettle();
    expect(forge.conversationCalls, 2);
  });

  testWidgets('a closed conversation section is never read', (tester) async {
    final forge = _forge();
    await _pump(
      tester,
      forge: forge,
      sections: (checks: true, description: true, conversation: false),
    );

    expect(find.text('CONVERSATION'), findsOneWidget);
    expect(find.byTooltip('Refresh conversation'), findsNothing);
    expect(forge.conversationCalls, 0);
  });

  testWidgets('refresh reads only the conversation again', (tester) async {
    final forge = _forge();
    final seen = await _pump(tester, forge: forge);
    final details = seen.details.length;
    final checks = seen.checks.length;

    await tester.tap(find.byTooltip('Refresh conversation'));
    await tester.pumpAndSettle();

    expect(forge.conversationCalls, 2);
    expect(seen.details.length, details);
    expect(seen.checks.length, checks);
    expect(find.text('Looks reasonable.'), findsOneWidget);
  });

  testWidgets('a conversation failure keeps description and CI', (
    tester,
  ) async {
    final forge = _forge()..conversationError = const ForgeOffline('x');
    await _pump(tester, forge: forge);

    expect(find.text('Could not reach GitHub.'), findsOneWidget);
    expect(find.text('CONVERSATION'), findsOneWidget);
    expect(find.text('Because it helps.'), findsOneWidget);
    expect(find.text('lint'), findsOneWidget);
  });

  testWidgets('off forge shows no conversation section', (tester) async {
    await _pump(
      tester,
      onForge: false,
      detail: () async => null,
      checks: () async => null,
    );

    expect(find.textContaining('CONVERSATION'), findsNothing);
    expect(find.byTooltip('Refresh conversation'), findsNothing);
  });

  for (final width in [336.0, 480.0, 800.0]) {
    testWidgets('conversation lays out without overflow at ${width}px', (
      tester,
    ) async {
      await _pump(
        tester,
        width: width,
        forge: _forge(conversation: _conversation(body: 'A long word ' * 40)),
      );
      expect(tester.takeException(), isNull);
      expect(find.byTooltip('Refresh conversation'), findsOneWidget);
    });
  }
}
