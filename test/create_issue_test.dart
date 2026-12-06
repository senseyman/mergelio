import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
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
import 'package:mergelio/ui/workspace/forge_issue_section.dart';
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
  owner: 'group/sub',
  repo: 'app',
);

typedef _Harness = ({
  ProviderContainer c,
  FakeWritableForge forge,
  List<Uri> opened,
  int Function() panelReads,
});

Future<_Harness> _pump(
  WidgetTester tester, {
  bool writes = true,
  ForgeWriteAccess access = const WriteAllowed(confirmed: true),
  ForgeError? accessError,
  bool launchSucceeds = true,
  ForgeHost host = _github,
}) async {
  tester.view.physicalSize = const Size(1200, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final forge = FakeWritableForge(host: host, access: access)
    ..accessError = accessError;
  final opened = <Uri>[];
  var panelReads = 0;
  final c = ProviderContainer(
    overrides: [
      settingsProvider.overrideWith(
        (_) => SettingsController(
          InMemorySettingsRepository(),
          AppSettings(forgeWritesEnabled: writes),
        ),
      ),
      forgeHttpClientProvider.overrideWithValue(
        MockClient((_) async => http.Response('', 404)),
      ),
      forgeHostProvider.overrideWith((ref, path) async => host),
      forgeProvider.overrideWith((ref, path) async => forge),
      issuePanelProvider.overrideWith((ref, path) async {
        panelReads++;
        return const <Issue>[];
      }),
      forgeLaunchUrlProvider.overrideWithValue((url) async {
        opened.add(url);
        return launchSucceeds;
      }),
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
        home: const Scaffold(body: ForgeIssueSection(repoPath: '/repo')),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (c: c, forge: forge, opened: opened, panelReads: () => panelReads);
}

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(ForgeIssueSection)));

Future<void> _tapNew(WidgetTester tester) async {
  await tester.tap(find.byTooltip(_l(tester).ixNew));
  await tester.pumpAndSettle();
}

Finder get _title => find.byKey(const ValueKey('ix-new-title'));
Finder get _body => find.byKey(const ValueKey('ix-new-body'));

Future<void> _drainToasts(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 10));

void main() {
  group('newIssueWebUrl', () {
    test('GitHub', () {
      expect(
        newIssueWebUrl(_github).toString(),
        'https://github.com/o/r/issues/new',
      );
    });

    test('GitLab, behind the separator', () {
      expect(
        newIssueWebUrl(_gitlab).toString(),
        'https://gitlab.com/group/sub/app/-/issues/new',
      );
    });
  });

  group('with forge actions off', () {
    testWidgets('opens the forge page and says what would bring the form', (
      tester,
    ) async {
      final h = await _pump(tester, writes: false);

      await _tapNew(tester);

      expect(h.opened.single.path, '/o/r/issues/new');
      expect(_title, findsNothing);
      final toast = h.c.read(toastProvider).single;
      expect(toast.title, _l(tester).cprOpenedInBrowser);
      expect(toast.description, _l(tester).ixHintOff);
      expect(h.forge.writeAccessCalls, 0);
      await _drainToasts(tester);
    });

    testWidgets('a page nothing opened is reported, with no hint', (
      tester,
    ) async {
      final h = await _pump(tester, writes: false, launchSucceeds: false);

      await _tapNew(tester);

      final toast = h.c.read(toastProvider).single;
      expect(toast.title, _l(tester).forgeCouldNotOpenNewIssue);
      expect(toast.kind, ToastKind.error);
      await _drainToasts(tester);
    });
  });

  testWidgets('a read-only token opens the page and names the scope', (
    tester,
  ) async {
    final h = await _pump(tester, access: const WriteReadOnly('repo'));

    await _tapNew(tester);

    expect(h.opened, hasLength(1));
    expect(
      h.c.read(toastProvider).single.description,
      _l(tester).ixHintReadOnly('repo'),
    );
    await _drainToasts(tester);
  });

  testWidgets('an access check that fails says so and opens the page', (
    tester,
  ) async {
    final h = await _pump(tester, accessError: const ForgeOffline('down'));

    await _tapNew(tester);

    expect(h.opened, hasLength(1));
    final toasts = h.c.read(toastProvider);
    expect(toasts.first.title, _l(tester).ixAccessUnknown('GitHub'));
    expect(toasts.first.kind, ToastKind.error);
    await _drainToasts(tester);
  });

  group('in the app', () {
    testWidgets('creates the issue, closes, and offers to open it', (
      tester,
    ) async {
      final h = await _pump(tester);
      final before = h.panelReads();

      await _tapNew(tester);
      expect(h.opened, isEmpty);
      final create = find.widgetWithText(FilledButton, _l(tester).cprCreate);
      // No title, nothing to send.
      expect(tester.widget<FilledButton>(create).onPressed, isNull);

      await tester.enterText(_title, '  Crash on open ');
      await tester.enterText(_body, 'Steps');
      await tester.pump();
      await tester.tap(create);
      await tester.pumpAndSettle();

      expect(h.forge.createdIssues, [('Crash on open', 'Steps')]);
      expect(_title, findsNothing);
      expect(h.panelReads(), before + 1);
      final toast = h.c.read(toastProvider).last;
      expect(toast.title, _l(tester).ixCreated(21));
      expect(toast.kind, ToastKind.success);

      toast.action!.onPressed();
      expect(h.c.read(issueTargetProvider), (repoPath: '/repo', number: 21));
      await _drainToasts(tester);
    });

    testWidgets('a failure keeps the form open with what was written', (
      tester,
    ) async {
      final h = await _pump(tester);
      h.forge.writeError = const ForgeRejected(422, 'nope');

      await _tapNew(tester);
      await tester.enterText(_title, 'Crash');
      await tester.enterText(_body, 'Steps');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, _l(tester).cprCreate));
      await tester.pumpAndSettle();

      expect(tester.widget<TextField>(_title).controller!.text, 'Crash');
      expect(tester.widget<TextField>(_body).controller!.text, 'Steps');
      expect(h.c.read(toastProvider).last.kind, ToastKind.error);
      await _drainToasts(tester);
    });

    testWidgets('no answer says it may have been created, and re-reads', (
      tester,
    ) async {
      final h = await _pump(tester);
      h.forge.writeError = const ForgeOffline('down');
      final before = h.panelReads();

      await _tapNew(tester);
      await tester.enterText(_title, 'Crash');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, _l(tester).cprCreate));
      await tester.pumpAndSettle();

      expect(
        h.c.read(toastProvider).last.description,
        _l(tester).ixMaybeCreated,
      );
      expect(h.panelReads(), before + 1);
      await _drainToasts(tester);
    });

    testWidgets('the form can hand over to the forge page', (tester) async {
      final h = await _pump(tester);

      await _tapNew(tester);
      await tester.tap(
        find.widgetWithText(TextButton, _l(tester).cprOpenInBrowser),
      );
      await tester.pumpAndSettle();

      expect(_title, findsNothing);
      expect(h.opened.single.path, '/o/r/issues/new');
    });
  });
}
