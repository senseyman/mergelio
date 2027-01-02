// Closing a tab lets go of what the app held for that repository: its loaded
// history, refs, squash links and the providers that follow its refreshes.
// Tabs still open, the active one or not, keep theirs so switching back paints
// at once.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_pty/flutter_pty.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/state/bisect.dart';
import 'package:mergelio/state/closed_tab_cleanup.dart';
import 'package:mergelio/state/notes.dart';
import 'package:mergelio/state/repo_actions.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/terminal.dart';
import 'package:mergelio/state/workspace.dart';

import 'support/refresh_counter.dart';

void main() {
  late WorkspaceController workspace;
  late ProviderContainer c;
  late Map<String, _FakePty> ptys;

  setUp(() {
    ptys = {};
    workspace = WorkspaceController()
      ..openRepo('/nowhere/a')
      ..openRepo('/nowhere/b')
      ..setActive(1);
    c = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(SilentGit()),
        workspaceProvider.overrideWith((ref) => workspace),
        ptyStarterProvider.overrideWithValue(
          (path, _) => PtySession.around(ptys[path] = _FakePty()),
        ),
      ],
    );
    c.read(closedTabCleanupProvider);
  });
  tearDown(() => c.dispose());

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  Future<void> loadEverything(String path) async {
    await c.read(repoDataProvider(path).future);
    await c.read(squashLinksProvider(path).future);
    await c.read(pendingOpProvider(path).future);
    await c.read(bisectStateProvider(path).future);
    // The graph reads this for every repository it shows.
    await c.read(noteIndexProvider(path).future);
    await settle();
  }

  test('repository state outlives its widgets while the tab is open', () async {
    await loadEverything('/nowhere/a');
    await loadEverything('/nowhere/b');

    workspace.setActive(2);
    await settle();

    for (final path in ['/nowhere/a', '/nowhere/b']) {
      expect(c.exists(repoDataProvider(path)), isTrue, reason: path);
      expect(c.exists(squashLinksProvider(path)), isTrue, reason: path);
      expect(c.exists(pendingOpProvider(path)), isTrue, reason: path);
      expect(c.exists(bisectStateProvider(path)), isTrue, reason: path);
      expect(c.exists(noteIndexProvider(path)), isTrue, reason: path);
    }
  });

  test('loaded history alone is kept too, with nothing following it', () async {
    await c.read(repoDataProvider('/nowhere/a').future);
    await settle();

    expect(c.exists(repoDataProvider('/nowhere/a')), isTrue);
  });

  test('closing a tab lets go of its repository state', () async {
    await loadEverything('/nowhere/a');
    await loadEverything('/nowhere/b');

    workspace.closeTab(1);
    await settle();

    expect(c.exists(repoDataProvider('/nowhere/a')), isFalse);
    expect(c.exists(squashLinksProvider('/nowhere/a')), isFalse);
    expect(c.exists(pendingOpProvider('/nowhere/a')), isFalse);
    expect(c.exists(bisectStateProvider('/nowhere/a')), isFalse);
    expect(c.exists(noteIndexProvider('/nowhere/a')), isFalse);
    expect(c.exists(repoDataProvider('/nowhere/b')), isTrue);
  });

  test('an operation reading a closed repository does not pin it', () async {
    await loadEverything('/nowhere/a');
    workspace.closeTab(1);
    await settle();

    // An operation started before the close finishes and reads the data.
    await c.read(repoDataProvider('/nowhere/a').future);
    await settle();

    expect(c.exists(repoDataProvider('/nowhere/a')), isFalse);
  });

  test('a repository closed and opened again is kept again', () async {
    await loadEverything('/nowhere/a');
    workspace.closeTab(1);
    await settle();

    workspace.openRepo('/nowhere/a');
    await c.read(repoDataProvider('/nowhere/a').future);
    await settle();

    expect(c.exists(repoDataProvider('/nowhere/a')), isTrue);
  });

  test('closing a tab ends its terminal session', () async {
    c.read(terminalSessionProvider('/nowhere/a'));
    await settle();
    expect(c.exists(terminalSessionProvider('/nowhere/a')), isTrue);

    workspace.closeTab(1);
    await settle();

    expect(c.exists(terminalSessionProvider('/nowhere/a')), isFalse);
    expect(ptys['/nowhere/a']!.killed, isTrue);
  });

  test('a profile switch lets go of the tabs it swaps out', () async {
    await loadEverything('/nowhere/a');
    await loadEverything('/nowhere/b');

    workspace.useProfile(
      'other',
      const WorkspaceSession(
        tabs: [
          (
            path: '/nowhere/b',
            groupId: null,
            viewMode: RepoViewMode.graph,
            openFiles: [],
            activeFile: null,
          ),
        ],
      ),
    );
    await settle();

    expect(c.exists(repoDataProvider('/nowhere/a')), isFalse);
    expect(repoCachesHold('/nowhere/a'), isFalse);
    // Kept across the switch by being open in both profiles.
    await c.read(repoDataProvider('/nowhere/b').future);
    await settle();
    expect(c.exists(repoDataProvider('/nowhere/b')), isTrue);
  });

  test('a load still running when its tab closes caches nothing', () async {
    final gate = Completer<void>();
    final tabs = WorkspaceController()
      ..openRepo('/nowhere/late')
      ..openRepo('/nowhere/b');
    final slow = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(_GatedGit(gate.future)),
        workspaceProvider.overrideWith((ref) => tabs),
      ],
    );
    addTearDown(slow.dispose);
    slow.read(closedTabCleanupProvider);
    final load = slow.read(repoDataProvider('/nowhere/late').future);
    // Whatever the load itself makes of losing its tab, only the cache is
    // under test here.
    final done = load.then<void>((_) {}, onError: (Object _) {});

    tabs.closeTab(1);
    gate.complete();
    await done;
    await Future<void>.delayed(Duration.zero);

    expect(repoCachesHold('/nowhere/late'), isFalse);
  });

  test('closing a tab drops the history and refs cached for it', () async {
    await loadEverything('/nowhere/a');
    await loadEverything('/nowhere/b');
    expect(repoCachesHold('/nowhere/a'), isTrue);

    workspace.closeTab(1);

    expect(repoCachesHold('/nowhere/a'), isFalse);
    expect(repoCachesHold('/nowhere/b'), isTrue);
  });
}

/// A shell that never started: records being killed, and nothing else.
class _FakePty implements Pty {
  bool killed = false;
  final _output = StreamController<Uint8List>();

  @override
  Stream<Uint8List> get output => _output.stream;

  @override
  bool kill([ProcessSignal signal = ProcessSignal.sigterm]) {
    killed = true;
    unawaited(_output.close());
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Answers every git call with empty output once [open] completes.
class _GatedGit extends SilentGit {
  final Future<void> open;
  _GatedGit(this.open);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    await open;
    return const GitResult(0, '', '');
  }
}
