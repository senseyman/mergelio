// The disk watch over the active repository costs a refresh per burst of file
// events. Nobody sees those refreshes while the dashboard covers the tab or
// the window is hidden, so after a while unseen the watch is dropped, and the
// repository is read once when it is shown again. A window merely in the
// background is still on screen and keeps updating.
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/repo_watcher.dart';
import 'package:mergelio/state/window_focus.dart';
import 'package:mergelio/state/workspace.dart';

import 'support/refresh_counter.dart';

void main() {
  const pauseAfter = Duration(milliseconds: 40);
  late Directory dir;
  late Map<String, int> refreshes;
  late WorkspaceController workspace;
  late ProviderContainer c;

  RepoWatcher watcher() => c.read(repoWatcherProvider);
  Future<void> wait(Duration d) => Future<void>.delayed(d);
  final longer = pauseAfter * 3;
  final shorter = pauseAfter ~/ 4;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_pause_');
    refreshes = {};
    workspace = WorkspaceController()..openRepo(dir.path);
    c = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(SilentGit()),
        workspaceProvider.overrideWith((ref) => workspace),
        watchPauseAfterProvider.overrideWithValue(pauseAfter),
        countRefreshes(refreshes),
      ],
    );
    c.listen(repoDataProvider(dir.path), (_, _) {});
    watcher();
  });
  tearDown(() async {
    c.dispose();
    await dir.delete(recursive: true);
  });

  test('watches the repository on screen', () {
    expect(watcher().watching, isTrue);
  });

  test('the dashboard covering the tab for a while drops the watch', () async {
    workspace.showDashboard();
    await wait(shorter);
    expect(watcher().watching, isTrue, reason: 'a glance costs nothing');

    await wait(longer);

    expect(watcher().watching, isFalse);
    expect(refreshes, isEmpty);
  });

  test('leaving the dashboard watches again and reads once', () async {
    workspace.showDashboard();
    await wait(longer);

    workspace.hideDashboard();

    expect(watcher().watching, isTrue);
    expect(refreshes, {dir.path: 1});
  });

  test('a glance at the dashboard neither drops the watch nor reads', () async {
    workspace.showDashboard();
    await wait(shorter);
    workspace.hideDashboard();
    await wait(longer);

    expect(watcher().watching, isTrue);
    expect(refreshes, isEmpty);
  });

  test('a hidden window drops the watch after a while', () async {
    c.read(windowHiddenProvider.notifier).state = true;
    await wait(longer);

    expect(watcher().watching, isFalse);
  });

  test('showing the window again watches again and reads once', () async {
    c.read(windowHiddenProvider.notifier).state = true;
    await wait(longer);

    c.read(windowHiddenProvider.notifier).state = false;

    expect(watcher().watching, isTrue);
    expect(refreshes, {dir.path: 1});
  });

  test('a window in the background keeps watching', () async {
    c.read(windowFocusedProvider.notifier).state = false;
    await wait(longer);

    expect(watcher().watching, isTrue);
  });

  test('still unseen after one cover lifts, the watch stays dropped', () async {
    workspace.showDashboard();
    c.read(windowHiddenProvider.notifier).state = true;
    await wait(longer);

    workspace.hideDashboard();

    expect(watcher().watching, isFalse);
    expect(refreshes, isEmpty);
  });

  test('a new tab opened under the dashboard is watched once shown', () async {
    workspace.showDashboard();
    await wait(longer);
    final other = await Directory.systemTemp.createTemp('mergelio_pause_b_');
    addTearDown(() => other.delete(recursive: true));

    // Opening a repository shows it, which lifts the dashboard.
    workspace.openRepo(other.path);

    expect(watcher().watching, isTrue);
  });

  group('a tab change while out of sight', () {
    late Directory other;

    setUp(() async {
      other = await Directory.systemTemp.createTemp('mergelio_pause_o_');
      workspace
        ..openRepo(other.path)
        ..setActive(1);
      // Shown before, so switching back to it would read it again.
      c.listen(repoDataProvider(other.path), (_, _) {});
      refreshes.clear();
    });
    tearDown(() => other.delete(recursive: true));

    test(
      'closing the tab under the dashboard keeps the watch dropped',
      () async {
        workspace.showDashboard();
        await wait(longer);

        workspace.closeTab(1);
        await wait(shorter);

        expect(watcher().watching, isFalse);
        expect(refreshes, isEmpty, reason: 'nobody sees the read');

        workspace.hideDashboard();

        expect(watcher().watching, isTrue);
        expect(refreshes, {other.path: 1});
      },
    );

    test('switching tabs in a hidden window keeps the watch dropped', () async {
      c.read(windowHiddenProvider.notifier).state = true;
      await wait(longer);

      workspace.setActive(2);

      expect(watcher().watching, isFalse);
      expect(refreshes, isEmpty);

      c.read(windowHiddenProvider.notifier).state = false;

      expect(watcher().watching, isTrue);
      expect(refreshes, {other.path: 1});
    });

    test(
      'switching tabs before the pause does not restart its clock',
      () async {
        c.read(windowHiddenProvider.notifier).state = true;
        await wait(pauseAfter * 0.75);
        workspace.setActive(2);
        expect(watcher().watching, isTrue, reason: 'not paused yet');

        await wait(pauseAfter * 0.75);

        expect(watcher().watching, isFalse);
      },
    );
  });
}
