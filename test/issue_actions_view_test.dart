import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/issue_view.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/issue/issue_view.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

IssueDetail _detail({
  IssueState state = IssueState.open,
  List<String> labels = const ['bug'],
}) => IssueDetail(
  issue: Issue(
    number: 3,
    title: 'Crash on open',
    state: state,
    author: const ForgeUser(login: 'ann'),
    labels: labels,
  ),
  body: 'Steps',
);

FakeWritableForge _forge({
  IssueDetail? detail,
  ForgeWriteAccess access = const WriteAllowed(confirmed: true),
}) => FakeWritableForge(
  host: _host,
  conversations: {3: const Conversation()},
  issueDetails: {3: detail ?? _detail()},
  access: access,
);

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required FakeWritableForge forge,
  bool writes = true,
}) async {
  tester.view.physicalSize = const Size(1200, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final c = ProviderContainer(
    overrides: [
      forgeProvider.overrideWith((ref, path) async => forge),
      forgeHostProvider.overrideWith((ref, path) async => _host),
      issueTargetProvider.overrideWith((ref) => (repoPath: '/repo', number: 3)),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          AppSettings(forgeWritesEnabled: writes),
        ),
      ),
    ],
  );
  addTearDown(c.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: const Scaffold(body: IssueView()),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return c;
}

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(IssueView)));

Finder get _field => find.byKey(const ValueKey('ix-composer-field'));

Future<void> _drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 10));

FilledButton _commentButton(WidgetTester tester) => tester.widget<FilledButton>(
  find.widgetWithText(FilledButton, _l(tester).fwComment),
);

void main() {
  group('with forge actions off', () {
    testWidgets('everything is shown, disabled, with the reason', (
      tester,
    ) async {
      final forge = _forge();
      await _pump(tester, forge: forge, writes: false);
      final l = _l(tester);

      expect(find.text(l.fwBlockedOff), findsOneWidget);
      expect(tester.widget<TextField>(_field).enabled, isFalse);
      expect(_commentButton(tester).onPressed, isNull);
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, l.ixClose),
            )
            .onPressed,
        isNull,
      );
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, l.ixLabels),
            )
            .onPressed,
        isNull,
      );
      // Nothing about the token was asked.
      expect(forge.writeAccessCalls, 0);
    });
  });

  group('comment', () {
    testWidgets('posts, clears the field and reads the comments again', (
      tester,
    ) async {
      final forge = _forge();
      final c = await _pump(tester, forge: forge);
      final before = forge.conversationCalls;

      expect(_commentButton(tester).onPressed, isNull);
      await tester.enterText(_field, 'Same here');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, _l(tester).fwComment));
      await tester.pumpAndSettle();

      expect(forge.issueComments, [(3, 'Same here')]);
      expect(tester.widget<TextField>(_field).controller!.text, isEmpty);
      expect(forge.conversationCalls, before + 1);
      expect(c.read(toastProvider).last.kind, ToastKind.success);
      await _drainToasts(tester);
    });

    testWidgets('an answer after the issue was put away reads nothing', (
      tester,
    ) async {
      final forge = _forge()..writeGate = Completer<void>();
      final c = await _pump(tester, forge: forge);

      await tester.enterText(_field, 'Same here');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, _l(tester).fwComment));
      await tester.pump();
      c.read(issueTargetProvider.notifier).state = null;
      await tester.pumpAndSettle();
      final before = forge.conversationCalls;

      forge.writeGate!.complete();
      await tester.pumpAndSettle();

      expect(forge.issueComments, [(3, 'Same here')]);
      expect(forge.conversationCalls, before);
      expect(c.read(toastProvider).last.kind, ToastKind.success);
      await _drainToasts(tester);
    });

    testWidgets('text written for one issue does not follow to the next', (
      tester,
    ) async {
      final forge = _forge();
      forge.issueDetails[5] = IssueDetail(
        issue: const Issue(
          number: 5,
          title: 'Other',
          state: IssueState.open,
          author: ForgeUser(login: 'bo'),
        ),
      );
      forge.conversations[5] = const Conversation();
      final c = await _pump(tester, forge: forge);

      await tester.enterText(_field, 'Meant for #3');
      await tester.pump();
      c.read(issueTargetProvider.notifier).state = (
        repoPath: '/repo',
        number: 5,
      );
      await tester.pumpAndSettle();

      expect(find.text('Other'), findsOneWidget);
      expect(tester.widget<TextField>(_field).controller!.text, isEmpty);
    });

    testWidgets('text survives scrolling the composer out of view', (
      tester,
    ) async {
      final long = IssueDetail(
        issue: const Issue(
          number: 3,
          title: 'Crash on open',
          state: IssueState.open,
          author: ForgeUser(login: 'ann'),
        ),
        body: List.filled(80, 'A line of the description.').join('\n\n'),
      );
      final forge = _forge(detail: long);
      await _pump(tester, forge: forge);
      tester.view.physicalSize = const Size(1200, 500);
      await tester.pumpAndSettle();

      final outer = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(_field, 400, scrollable: outer);
      await tester.enterText(_field, 'Half a thought');
      await tester.pump();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      await tester.drag(find.byType(ListView).first, const Offset(0, 20000));
      await tester.pumpAndSettle();
      expect(_field, findsNothing);
      await tester.scrollUntilVisible(_field, 400, scrollable: outer);

      expect(
        tester.widget<TextField>(_field).controller!.text,
        'Half a thought',
      );
    });

    testWidgets('a failure keeps the text', (tester) async {
      final forge = _forge()..writeError = const ForgeRejected(422, 'locked');
      final c = await _pump(tester, forge: forge);

      await tester.enterText(_field, 'Same here');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, _l(tester).fwComment));
      await tester.pumpAndSettle();

      expect(forge.issueComments, isEmpty);
      expect(tester.widget<TextField>(_field).controller!.text, 'Same here');
      expect(c.read(toastProvider).last.kind, ToastKind.error);
      await _drainToasts(tester);
    });

    testWidgets('a read-only token disables it, saying which scope', (
      tester,
    ) async {
      final forge = _forge(access: const WriteReadOnly('repo'));
      await _pump(tester, forge: forge);

      expect(find.textContaining('repo'), findsWidgets);
      expect(tester.widget<TextField>(_field).enabled, isFalse);
    });
  });

  group('close and reopen', () {
    testWidgets('closes an open issue and reads it again', (tester) async {
      final forge = _forge();
      final c = await _pump(tester, forge: forge);
      final before = forge.issueCalls;
      // The sidebar's open-issue list, as if its section were open.
      c.listen(issuePanelProvider('/repo'), (_, _) {});
      await tester.pumpAndSettle();
      final listed = forge.issuesCalls;

      await tester.tap(find.widgetWithText(OutlinedButton, _l(tester).ixClose));
      await tester.pumpAndSettle();

      expect(forge.issueOpenChanges, [(3, false)]);
      expect(forge.issueCalls, before + 1);
      // A closed issue leaves the open list.
      expect(forge.issuesCalls, listed + 1);
      await _drainToasts(tester);
    });

    testWidgets('a closed issue offers reopen instead', (tester) async {
      final forge = _forge(detail: _detail(state: IssueState.closed));
      await _pump(tester, forge: forge);
      final l = _l(tester);

      expect(find.widgetWithText(OutlinedButton, l.ixClose), findsNothing);
      await tester.tap(find.widgetWithText(OutlinedButton, l.ixReopen));
      await tester.pumpAndSettle();

      expect(forge.issueOpenChanges, [(3, true)]);
      await _drainToasts(tester);
    });

    testWidgets('a second press while one is sending does nothing', (
      tester,
    ) async {
      final forge = _forge()..writeGate = Completer<void>();
      await _pump(tester, forge: forge);
      final close = find.widgetWithText(OutlinedButton, _l(tester).ixClose);

      await tester.tap(close);
      await tester.pump();
      expect(tester.widget<OutlinedButton>(close).onPressed, isNull);

      forge.writeGate!.complete();
      await tester.pumpAndSettle();
      expect(forge.issueOpenChanges, [(3, false)]);
      await _drainToasts(tester);
    });
  });

  group('labels', () {
    Future<void> openLabels(WidgetTester tester) async {
      await tester.tap(
        find.widgetWithText(OutlinedButton, _l(tester).ixLabels),
      );
      await tester.pumpAndSettle();
    }

    Finder tile(String name) => find.widgetWithText(CheckboxListTile, name);

    bool ticked(WidgetTester tester, String name) =>
        tester.widget<CheckboxListTile>(tile(name)).value ?? false;

    testWidgets('lists the repository labels with the current ones ticked', (
      tester,
    ) async {
      final forge = _forge();
      await _pump(tester, forge: forge);

      await openLabels(tester);

      expect(forge.issueLabelsCalls, 1);
      expect(ticked(tester, 'bug'), isTrue);
      expect(ticked(tester, 'docs'), isFalse);
      expect(ticked(tester, 'enhancement'), isFalse);
    });

    testWidgets('saves only what changed and reads the issue again', (
      tester,
    ) async {
      final forge = _forge();
      await _pump(tester, forge: forge);
      final before = forge.issueCalls;

      await openLabels(tester);
      final save = find.widgetWithText(FilledButton, _l(tester).ixLabelsSave);
      // Nothing changed yet: nothing to save.
      expect(tester.widget<FilledButton>(save).onPressed, isNull);

      await tester.tap(tile('bug'));
      await tester.tap(tile('docs'));
      await tester.pump();
      await tester.tap(save);
      await tester.pumpAndSettle();

      final edit = forge.labelEdits.single;
      expect(edit.$1, 3);
      expect(edit.$2, {'docs'});
      expect(edit.$3, {'bug'});
      expect(forge.issueCalls, before + 1);
      // The dialog has closed.
      expect(tile('docs'), findsNothing);
      await _drainToasts(tester);
    });

    testWidgets('a label the list lacks can still be taken off', (
      tester,
    ) async {
      final forge = _forge(detail: _detail(labels: ['legacy']));
      await _pump(tester, forge: forge);

      await openLabels(tester);
      expect(ticked(tester, 'legacy'), isTrue);
      await tester.tap(tile('legacy'));
      await tester.pump();
      await tester.tap(
        find.widgetWithText(FilledButton, _l(tester).ixLabelsSave),
      );
      await tester.pumpAndSettle();

      final edit = forge.labelEdits.single;
      expect(edit.$2, isEmpty);
      expect(edit.$3, {'legacy'});
      await _drainToasts(tester);
    });

    testWidgets('a repository without labels says so', (tester) async {
      final forge = _forge(detail: _detail(labels: []))..repoLabels = const [];
      await _pump(tester, forge: forge);

      await openLabels(tester);

      expect(find.text(_l(tester).ixLabelsNone), findsOneWidget);
    });

    testWidgets('a failed read of the labels is shown in the dialog', (
      tester,
    ) async {
      final forge = _forge()..labelsError = const ForgeOffline('down');
      await _pump(tester, forge: forge);

      await openLabels(tester);

      expect(find.byType(CheckboxListTile), findsNothing);
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, _l(tester).ixLabelsSave),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('a failed save keeps the dialog open with the choice', (
      tester,
    ) async {
      final forge = _forge()..writeError = const ForgeRejected(422, 'no');
      await _pump(tester, forge: forge);

      await openLabels(tester);
      await tester.tap(tile('docs'));
      await tester.pump();
      await tester.tap(
        find.widgetWithText(FilledButton, _l(tester).ixLabelsSave),
      );
      await tester.pumpAndSettle();

      expect(ticked(tester, 'docs'), isTrue);
      await _drainToasts(tester);
    });
  });

  testWidgets('fits the narrowest centre column', (tester) async {
    final forge = _forge();
    await _pump(tester, forge: forge);
    for (final width in [336.0, 480.0]) {
      tester.view.physicalSize = Size(width, 1600);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
