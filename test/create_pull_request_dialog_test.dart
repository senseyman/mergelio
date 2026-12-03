import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/create_pull_request.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/open_review.dart';
import 'package:mergelio/state/review.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/workspace/create_pull_request.dart';
import 'package:mergelio/ui/workspace/forge_presentation.dart';

import 'support/fake_forge.dart';

const _github = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

const _gitlab = ForgeHost(
  kind: ForgeKind.gitlab,
  host: 'gitlab.com',
  owner: 'o',
  repo: 'r',
);

const _proposal = PullRequestProposal(
  target: 'main',
  title: 'Add x',
  body: '## What\n',
);

class _Harness {
  final ProviderContainer container;
  final FakeWritableForge forge;
  final List<Uri> launched;
  final List<(String, String, String, bool)> pushes;
  final List<int> fetched;
  _Harness(
    this.container,
    this.forge,
    this.launched,
    this.pushes,
    this.fetched,
  );

  List<Toast> get toasts => container.read(toastProvider);
}

Future<_Harness> _pump(
  WidgetTester tester, {
  bool writes = true,
  ForgeHost host = _github,
  ForgeWriteAccess access = const WriteAllowed(confirmed: true),
  FakeWritableForge? forge,
  NewRequestSource? source = const NewRequestSource(
    name: 'feat/x',
    push: PushFirst.none,
    localBranch: 'feat/x',
  ),
  List<String> targets = const ['main', 'release'],
  bool pushSucceeds = true,
  PullRequestProposal proposal = _proposal,
  Future<PullRequestProposal>? proposalLater,
  Completer<void>? pushGate,
  bool launchSucceeds = true,
  int? Function(String local, String remoteName)? ahead,
}) async {
  tester.view.physicalSize = const Size(1200, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final fake = forge ?? FakeWritableForge(host: host, access: access);
  final launched = <Uri>[];
  final pushes = <(String, String, String, bool)>[];
  final fetched = <int>[];
  final container = ProviderContainer(
    overrides: [
      forgeProvider.overrideWith((ref, p) async => fake),
      localAheadProvider.overrideWith(
        (ref, k) async => ahead?.call(k.local, k.remoteName),
      ),
      pullRequestProposalProvider.overrideWith(
        (ref, k) => proposalLater ?? Future.value(proposal),
      ),
      forgeLaunchUrlProvider.overrideWithValue((url) async {
        launched.add(url);
        return launchSucceeds;
      }),
      pushBranchForRequestProvider.overrideWithValue((
        repoPath,
        local, {
        required remoteName,
        required setUpstream,
      }) async {
        pushes.add((repoPath, local, remoteName, setUpstream));
        await pushGate?.future;
        return pushSucceeds;
      }),
      forgeFetchPullRequestForReviewProvider.overrideWithValue((
        repoPath,
        kind,
        number,
        target,
      ) async {
        fetched.add(number);
        return (base: 'b' * 40, head: 'a' * 40);
      }),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          AppSettings(forgeWritesEnabled: writes),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData(extensions: [AppTokens.dark()]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => startPullRequest(
                context,
                repoPath: '/repo',
                host: host,
                branchLabel: 'feat/x',
                source: source,
                targets: targets,
              ),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('go'));
  if (proposalLater == null) {
    await tester.pumpAndSettle();
  } else {
    // The proposal is still being read, and its progress bar never settles.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }
  return _Harness(container, fake, launched, pushes, fetched);
}

/// Lets a toast's dismiss timer run out, so none is left pending when the
/// test ends.
Future<void> _drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 10));

final _dialog = find.byType(CreatePullRequestDialog);
final _title = find.byKey(const ValueKey('cpr-title'));
final _body = find.byKey(const ValueKey('cpr-body'));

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
  testWidgets('writes switched off: the forge page opens, as before, and '
      'the token is never asked about', (tester) async {
    final h = await _pump(tester, writes: false);

    expect(_dialog, findsNothing);
    expect(
      h.launched.single.toString(),
      'https://github.com/o/r/compare/feat/x?expand=1',
    );
    expect(h.forge.writeAccessCalls, 0);
    // Says why, and how to get the form instead.
    final hint = h.toasts.single;
    expect(hint.kind, ToastKind.info);
    expect(hint.title, 'Opened in your browser');
    expect(hint.description, contains('Allow actions on the forge'));
    expect(hint.description, contains('Preferences → Credentials'));
    await _drainToasts(tester);
  });

  testWidgets('a read-only token falls back to the forge page and names the '
      'scope it lacks', (tester) async {
    final h = await _pump(tester, access: const WriteReadOnly('repo'));

    expect(_dialog, findsNothing);
    expect(h.launched, hasLength(1));
    expect(h.toasts.single.title, 'Opened in your browser');
    expect(h.toasts.single.description, contains('“repo”'));
    await _drainToasts(tester);
  });

  testWidgets('no token: the forge page opens and the hint says to add one', (
    tester,
  ) async {
    final h = await _pump(tester, access: const WriteNoToken());
    expect(_dialog, findsNothing);
    expect(h.launched, hasLength(1));
    expect(h.toasts.single.description, contains('add a GitHub token'));
    await _drainToasts(tester);
  });

  testWidgets('no hint when the browser did not open: that failure is '
      'the one to report', (tester) async {
    final h = await _pump(tester, writes: false, launchSucceeds: false);
    expect(h.toasts.single.kind, ToastKind.error);
    expect(h.toasts.single.title, isNot('Opened in your browser'));
    await _drainToasts(tester);
  });

  testWidgets('GitLab\'s hint speaks of merge requests', (tester) async {
    final h = await _pump(tester, writes: false, host: _gitlab);
    expect(h.toasts.single.description, contains('merge requests'));
    await _drainToasts(tester);
  });

  testWidgets('switched off and not on origin: asked to push first, as '
      'before', (tester) async {
    final h = await _pump(
      tester,
      writes: false,
      source: const NewRequestSource(
        name: 'feat/x',
        push: PushFirst.publish,
        localBranch: 'feat/x',
      ),
    );

    expect(_dialog, findsNothing);
    expect(h.launched, isEmpty);
    expect(h.toasts.single.title, contains('Push feat/x to origin first'));
    await _drainToasts(tester);
  });

  testWidgets('a branch on no usable remote is asked to be pushed', (
    tester,
  ) async {
    final h = await _pump(tester, source: null);
    expect(_dialog, findsNothing);
    expect(h.toasts.single.title, contains('Push feat/x to origin first'));
    await _drainToasts(tester);
  });

  testWidgets('the form starts from the proposal and creates the request', (
    tester,
  ) async {
    final h = await _pump(tester);

    expect(_dialog, findsOneWidget);
    expect(find.text('Create pull request'), findsOneWidget);
    expect(tester.widget<TextField>(_title).controller!.text, 'Add x');
    expect(tester.widget<TextField>(_body).controller!.text, '## What\n');

    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(h.forge.created.single, (
      'feat/x',
      'main',
      'Add x',
      '## What\n',
      false,
    ));
    expect(_dialog, findsNothing);
    expect(h.toasts.single.title, 'Pull request #12 created');
    expect(h.pushes, isEmpty);
    await _drainToasts(tester);
  });

  testWidgets('what the person writes is what is sent, draft included', (
    tester,
  ) async {
    final h = await _pump(tester);

    await tester.enterText(_title, 'My title');
    await tester.enterText(_body, 'My body');
    await tester.tap(find.text('Create as draft'));
    await tester.pump();
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(h.forge.created.single, (
      'feat/x',
      'main',
      'My title',
      'My body',
      true,
    ));
    await _drainToasts(tester);
  });

  testWidgets('another target can be chosen', (tester) async {
    final h = await _pump(tester);

    await tester.tap(find.byKey(const ValueKey('cpr-target')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('release').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(h.forge.created.single.$2, 'release');
    await _drainToasts(tester);
  });

  testWidgets('the source is never offered as its own target', (tester) async {
    await _pump(tester, targets: const ['main', 'feat/x']);

    await tester.tap(find.byKey(const ValueKey('cpr-target')));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byWidgetPredicate((w) => w is DropdownMenuItem<String>),
        matching: find.text('feat/x'),
      ),
      findsNothing,
    );
  });

  testWidgets('with no title nothing can be sent', (tester) async {
    await _pump(tester);

    await tester.enterText(_title, '   ');
    await tester.pump();
    expect(_enabled(tester, 'Create'), isFalse);
  });

  testWidgets('with no default branch known, a target must be chosen', (
    tester,
  ) async {
    final h = await _pump(
      tester,
      proposal: const PullRequestProposal(target: null, title: 'T', body: ''),
    );

    expect(_enabled(tester, 'Create'), isFalse);
    await tester.tap(find.byKey(const ValueKey('cpr-target')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('main').last);
    await tester.pumpAndSettle();
    expect(_enabled(tester, 'Create'), isTrue);
    expect(h.forge.created, isEmpty);
  });

  testWidgets('a refusal keeps the form open with what was written', (
    tester,
  ) async {
    final h = await _pump(tester);
    h.forge.writeError = const ForgeRejected(
      422,
      'A pull request already exists for o:feat/x.',
    );

    await tester.enterText(_title, 'Kept');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(_dialog, findsOneWidget);
    expect(tester.widget<TextField>(_title).controller!.text, 'Kept');
    expect(
      h.toasts.single.description,
      contains('A pull request already exists'),
    );
    expect(_enabled(tester, 'Create'), isTrue);
    await _drainToasts(tester);
  });

  testWidgets('no answer: says it may have been created', (tester) async {
    final h = await _pump(tester);
    h.forge.writeError = const ForgeOffline('timed out');

    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(h.toasts.single.description, contains('may have been created'));
    await _drainToasts(tester);
  });

  testWidgets('nothing can be sent twice while one is under way', (
    tester,
  ) async {
    final h = await _pump(tester);
    final gate = Completer<void>();
    h.forge.writeGate = gate;

    await tester.tap(find.text('Create'));
    await tester.pump();
    expect(_enabled(tester, 'Create'), isFalse);

    gate.complete();
    await tester.pumpAndSettle();
    expect(h.forge.created, hasLength(1));
    await _drainToasts(tester);
  });

  testWidgets('a branch origin lacks is pushed, tracking, before the '
      'request is created', (tester) async {
    final h = await _pump(
      tester,
      source: const NewRequestSource(
        name: 'feat/x',
        push: PushFirst.publish,
        localBranch: 'local-x',
      ),
    );

    expect(find.textContaining('not on origin yet'), findsOneWidget);
    await tester.tap(find.text('Push and create'));
    await tester.pumpAndSettle();

    expect(h.pushes.single, ('/repo', 'local-x', 'feat/x', true));
    expect(h.forge.created.single.$1, 'feat/x');
    await _drainToasts(tester);
  });

  testWidgets('a failed push creates nothing and keeps the form', (
    tester,
  ) async {
    final h = await _pump(
      tester,
      pushSucceeds: false,
      source: const NewRequestSource(
        name: 'feat/x',
        push: PushFirst.publish,
        localBranch: 'feat/x',
      ),
    );

    await tester.tap(find.text('Push and create'));
    await tester.pumpAndSettle();

    expect(h.forge.created, isEmpty);
    expect(_dialog, findsOneWidget);
    expect(_enabled(tester, 'Push and create'), isTrue);
  });

  testWidgets('once pushed, a retry after a refusal does not push again', (
    tester,
  ) async {
    final h = await _pump(
      tester,
      source: const NewRequestSource(
        name: 'feat/x',
        push: PushFirst.publish,
        localBranch: 'feat/x',
      ),
    );
    h.forge.writeError = const ForgeRejected(422, 'nope');
    await tester.tap(find.text('Push and create'));
    await tester.pumpAndSettle();
    expect(h.pushes, hasLength(1));

    h.forge.writeError = null;
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(h.pushes, hasLength(1));
    expect(h.forge.created, hasLength(1));
    await _drainToasts(tester);
  });

  testWidgets('new commits are pushed first unless the person says not', (
    tester,
  ) async {
    const ahead = NewRequestSource(
      name: 'feat/x',
      push: PushFirst.ahead,
      localBranch: 'feat/x',
      ahead: 2,
    );
    final h = await _pump(tester, source: ahead);

    final box = find.text('Push 2 new commits first');
    expect(box, findsOneWidget);
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(h.pushes.single, ('/repo', 'feat/x', 'feat/x', false));
    await _drainToasts(tester);
  });

  testWidgets('unticking the push sends the request as origin has it', (
    tester,
  ) async {
    final h = await _pump(
      tester,
      source: const NewRequestSource(
        name: 'feat/x',
        push: PushFirst.ahead,
        localBranch: 'feat/x',
        ahead: 1,
      ),
    );

    await tester.tap(find.text('Push 1 new commit first'));
    await tester.pump();
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(h.pushes, isEmpty);
    expect(h.forge.created, hasLength(1));
    await _drainToasts(tester);
  });

  testWidgets('the created request can be opened for review', (tester) async {
    final h = await _pump(tester);
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    h.toasts.single.action!.onPressed();
    await tester.pumpAndSettle();

    expect(h.fetched, [12]);
    final target = h.container.read(reviewTargetProvider)!;
    expect(target.pullRequest!.number, 12);
    expect(target.pullRequest!.targetBranch, 'main');
    await _drainToasts(tester);
  });

  testWidgets('the forge page is one click away', (tester) async {
    final h = await _pump(tester);

    await tester.tap(find.text('Open in browser'));
    await tester.pumpAndSettle();

    expect(_dialog, findsNothing);
    expect(h.launched.single.path, '/o/r/compare/feat/x');
    expect(h.forge.created, isEmpty);
  });

  testWidgets('GitLab words it as a merge request', (tester) async {
    final h = await _pump(tester, host: _gitlab);

    expect(find.text('Create merge request'), findsOneWidget);
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(h.toasts.single.title, 'Merge request !12 created');
    await _drainToasts(tester);
  });

  testWidgets('fits the narrowest window without overflow', (tester) async {
    await _pump(tester);
    for (final width in [1200.0, 800.0, 520.0]) {
      tester.view.physicalSize = Size(width, 900);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$width');
    }
  });

  testWidgets('what is typed before the proposal is read is kept', (
    tester,
  ) async {
    final later = Completer<PullRequestProposal>();
    await _pump(tester, proposalLater: later.future);

    await tester.enterText(_title, 'Mine');
    later.complete(_proposal);
    await tester.pumpAndSettle();

    expect(tester.widget<TextField>(_title).controller!.text, 'Mine');
    // The part not yet touched is still filled in.
    expect(tester.widget<TextField>(_body).controller!.text, '## What\n');
  });

  testWidgets('cannot be closed while a push or a create is under way', (
    tester,
  ) async {
    final pushGate = Completer<void>();
    final h = await _pump(
      tester,
      pushGate: pushGate,
      source: const NewRequestSource(
        name: 'feat/x',
        push: PushFirst.publish,
        localBranch: 'feat/x',
      ),
    );
    final writeGate = Completer<void>();
    h.forge.writeGate = writeGate;

    await tester.tap(find.text('Push and create'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(_dialog, findsOneWidget);

    pushGate.complete();
    await tester.pump();
    await tester.tapAt(const Offset(5, 5));
    await tester.pump();
    expect(_dialog, findsOneWidget);

    writeGate.complete();
    await tester.pumpAndSettle();
    expect(h.forge.created, hasLength(1));
    expect(_dialog, findsNothing);
    await _drainToasts(tester);
  });

  testWidgets('can be closed while idle', (tester) async {
    await _pump(tester);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(_dialog, findsNothing);
  });

  group('what origin is missing', () {
    testWidgets('a branch pushed without tracking that has new commits '
        'offers to push them', (tester) async {
      final h = await _pump(
        tester,
        ahead: (local, name) => 2,
        source: const NewRequestSource(
          name: 'feat/x',
          push: PushFirst.none,
          localBranch: 'feat/x',
        ),
      );

      expect(find.text('Push 2 new commits first'), findsOneWidget);
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(h.pushes.single, ('/repo', 'feat/x', 'feat/x', false));
      await _drainToasts(tester);
    });

    testWidgets('git\'s count wins over a stale one: nothing to push', (
      tester,
    ) async {
      final h = await _pump(
        tester,
        ahead: (local, name) => 0,
        source: const NewRequestSource(
          name: 'feat/x',
          push: PushFirst.ahead,
          localBranch: 'feat/x',
          ahead: 3,
        ),
      );

      expect(find.textContaining('new commit'), findsNothing);
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(h.pushes, isEmpty);
      await _drainToasts(tester);
    });

    testWidgets('with writes off, the forge page opens and says what origin '
        'lacks, with a push one click away', (tester) async {
      final h = await _pump(
        tester,
        writes: false,
        ahead: (local, name) => 2,
        source: const NewRequestSource(
          name: 'feat/x',
          push: PushFirst.none,
          localBranch: 'feat/x',
        ),
      );

      expect(h.launched, hasLength(1));
      final toast = h.toasts.singleWhere((t) => t.kind == ToastKind.warning);
      expect(toast.title, contains('2 commits'));
      expect(toast.kind, ToastKind.warning);
      toast.action!.onPressed();
      await tester.pumpAndSettle();
      expect(h.pushes.single, ('/repo', 'feat/x', 'feat/x', false));
      await _drainToasts(tester);
    });

    testWidgets('with writes off and nothing missing, no warning', (
      tester,
    ) async {
      final h = await _pump(tester, writes: false, ahead: (local, name) => 0);
      expect(h.launched, hasLength(1));
      expect(h.toasts.where((t) => t.kind == ToastKind.warning), isEmpty);
      await _drainToasts(tester);
    });
  });

  testWidgets('access that cannot be checked is reported, and the forge '
      'page opens instead', (tester) async {
    final forge = FakeWritableForge(host: _github)
      ..accessError = const ForgeOffline('timed out');
    final h = await _pump(tester, forge: forge);

    expect(_dialog, findsNothing);
    expect(h.launched, hasLength(1));
    // The error says why; a hint about switches would be wrong here.
    expect(h.toasts.single.kind, ToastKind.error);
    await _drainToasts(tester);

    // The failure is not kept: the next try asks again, and gets the form.
    forge.accessError = null;
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(_dialog, findsOneWidget);
  });

  testWidgets('with no branches to pick from, the target can be typed', (
    tester,
  ) async {
    final h = await _pump(
      tester,
      targets: const [],
      proposal: const PullRequestProposal(target: null, title: 'T', body: ''),
    );

    expect(_enabled(tester, 'Create'), isFalse);
    await tester.enterText(
      find.byKey(const ValueKey('cpr-target-text')),
      'dev',
    );
    await tester.pump();
    expect(_enabled(tester, 'Create'), isTrue);
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(h.forge.created.single.$2, 'dev');
    await _drainToasts(tester);
  });
}
