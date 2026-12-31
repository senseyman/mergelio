import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/merge_prediction.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/state/merge_prediction.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';

const _repo = '/r';

/// Answers `merge-tree --stdin` from a table of `theirs` tips to conflicted
/// paths, recording each run's input.
class _MergeTreeGit implements GitService {
  final Map<String, List<String>> conflictsByTheirs;
  final List<String> inputs = [];

  /// `git config --get` answers, by key.
  final Map<String, String> config = {};

  /// How many `git config --get` calls were made.
  int configReads = 0;

  /// How many runs of more than one pair throw, as a timed-out git does.
  int failingBatches = 0;
  _MergeTreeGit(this.conflictsByTheirs);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    if (args.first == 'config' && args.length == 3 && args[1] == '--get') {
      configReads++;
      final v = config[args[2]];
      return v == null ? const GitResult(1, '', '') : GitResult(0, '$v\n', '');
    }
    if (args.first != 'merge-tree') return const GitResult(0, '', '');
    inputs.add(stdin ?? '');
    final lines = (stdin ?? '').split('\n').where((l) => l.isNotEmpty);
    if (lines.length > 1 && failingBatches > 0) {
      failingBatches--;
      throw GitException('git merge-tree timed out after 120s');
    }
    final out = StringBuffer();
    for (final line in (stdin ?? '').split('\n')) {
      if (line.isEmpty) continue;
      final theirs = line.split(' ')[1];
      final paths = conflictsByTheirs[theirs] ?? const [];
      out.write(paths.isEmpty ? '1\x00t\x00\x00' : '0\x00t\x00');
      for (final p in paths) {
        out.write('$p\x00');
      }
      if (paths.isNotEmpty) out.write('\x00');
    }
    return GitResult(0, out.toString(), '');
  }

  @override
  Future<bool> isRepository(String path) async => true;

  @override
  Future<String> version() async => 'git version 2.50.0';
}

String _sha(int i) => '$i'.padLeft(40, '0');

void main() {
  late _MergeTreeGit git;
  late RepoData data;
  late String version;
  late String pullStrategy;

  ProviderContainer container() {
    final c = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(git),
        gitVersionProvider.overrideWith((ref) async => version),
        forecastRetryProvider.overrideWithValue(
          const Duration(milliseconds: 50),
        ),
        repoDataProvider.overrideWith((ref, p) async => data),
        settingsProvider.overrideWith(
          (ref) => SettingsController(
            InMemorySettingsRepository(),
            AppSettings(pullStrategy: pullStrategy),
          ),
        ),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  Future<MergeForecast> forecast(ProviderContainer c) async {
    final sub = c.listen(mergeForecastProvider(_repo), (_, _) {});
    addTearDown(sub.close);
    return c.read(mergeForecastProvider(_repo).future);
  }

  Future<MergeForecast> pullForecast(ProviderContainer c) async {
    final sub = c.listen(pullForecastProvider(_repo), (_, _) {});
    addTearDown(sub.close);
    return c.read(pullForecastProvider(_repo).future);
  }

  setUp(() {
    git = _MergeTreeGit({
      _sha(2): ['f.txt'],
      _sha(9): ['a', 'b'],
    });
    version = 'git version 2.45.1';
    pullStrategy = 'merge';
    data = RepoData(
      branches: [
        Branch(
          name: 'main',
          current: true,
          tip: _sha(1),
          upstream: 'origin/main',
          ahead: 1,
          behind: 1,
        ),
        Branch(name: 'topic', tip: _sha(2)),
        Branch(name: 'side', tip: _sha(3)),
      ],
      remoteBranches: [
        RemoteBranch(remote: 'origin', branch: 'main', tip: _sha(9)),
      ],
    );
  });

  test('predicts each branch into the current one, in one git run', () async {
    final f = await forecast(container());

    expect(f.into, 'main');
    expect(f.branches['topic'], const MergePrediction(conflicts: ['f.txt']));
    expect(f.branches['side']!.clean, isTrue);
    expect(f.branches.containsKey('main'), isFalse);
    expect(git.inputs, hasLength(1));
    // The upstream has its own run, so the pull warning never waits on this.
    expect(git.inputs.single, isNot(contains(_sha(9))));
  });

  test('a diverged upstream is predicted for pulling, on its own', () async {
    final f = await pullForecast(container());
    expect(f.pull, const MergePrediction(conflicts: ['a', 'b']));
    expect(git.inputs.single, '${_sha(1)} ${_sha(9)}\n');
  });

  test('the pull warning answers when the branch run times out', () async {
    git.failingBatches = 99;
    final c = container();
    expect((await pullForecast(c)).pull!.conflicts, ['a', 'b']);
    await expectLater(forecast(c), throwsA(isA<GitException>()));
  });

  test('a run that failed is tried again later', () async {
    git.failingBatches = 1;
    final c = container();
    final sub = c.listen(mergeForecastProvider(_repo), (_, _) {});
    addTearDown(sub.close);
    await expectLater(
      c.read(mergeForecastProvider(_repo).future),
      throwsA(isA<GitException>()),
    );

    await Future<void>.delayed(const Duration(milliseconds: 120));
    final f = await c.read(mergeForecastProvider(_repo).future);
    expect(f.branches['topic']!.conflicts, ['f.txt']);
  });

  test('no pull prediction when pulling rebases', () async {
    pullStrategy = 'rebase';
    final f = await pullForecast(container());
    expect(f.pull, isNull);
    expect(git.inputs, isEmpty);
  });

  test(
    'no pull prediction when git itself is set to pull by rebasing',
    () async {
      // Mergelio's Merge leaves the choice to git, so git's setting decides.
      git.config['pull.rebase'] = 'true';
      final f = await pullForecast(container());
      expect(f.pull, isNull);
      expect(git.inputs, isEmpty);
    },
  );

  test('the branch\'s own rebase setting wins over pull.rebase', () async {
    git.config['pull.rebase'] = 'true';
    git.config['branch.main.rebase'] = 'false';
    expect((await pullForecast(container())).pull, isNotNull);
  });

  test('no pull prediction when only behind or only ahead', () async {
    data = data.copyWith(
      branches: [
        data.branches.first.copyWith(ahead: 0),
        ...data.branches.skip(1),
      ],
    );
    final f = await pullForecast(container());
    expect(f.pull, isNull);
  });

  test('an older git predicts nothing and runs nothing', () async {
    version = 'git version 2.39.2';
    final c = container();
    final f = await forecast(c);
    expect(f.branches, isEmpty);
    expect((await pullForecast(c)).pull, isNull);
    expect(git.inputs, isEmpty);
  });

  test('a detached HEAD has nothing to merge into', () async {
    data = data.copyWith(
      branches: [for (final b in data.branches) b.copyWith(current: false)],
    );
    final f = await forecast(container());
    expect(f.branches, isEmpty);
    expect(git.inputs, isEmpty);
  });

  test('at most the cap of branches is predicted', () async {
    data = data.copyWith(
      branches: [
        data.branches.first,
        for (var i = 0; i < kForecastBranches + 10; i++)
          Branch(name: 'b$i', tip: _sha(100 + i)),
      ],
    );
    final f = await forecast(container());
    expect(f.branches, hasLength(kForecastBranches));
  });

  test('a branch already at the current tip is not asked about', () async {
    data = data.copyWith(
      branches: [
        ...data.branches,
        Branch(name: 'same', tip: _sha(1)),
      ],
    );
    final f = await forecast(container());
    expect(f.branches.containsKey('same'), isFalse);
    expect(git.inputs.join(), isNot(contains('${_sha(1)} ${_sha(1)}')));
  });

  test('a change to git\'s rebase setting shows after the next full reload, '
      'without merging again', () async {
    final c = container();
    expect((await pullForecast(c)).pull, isNotNull);
    expect(git.inputs, hasLength(1));

    Future<MergeForecast> fullReload(int version) async {
      data = data.copyWith(refsVersion: version);
      c.invalidate(repoDataProvider(_repo));
      await c.read(repoDataProvider(_repo).future);
      await Future<void>.delayed(Duration.zero);
      return c.read(pullForecastProvider(_repo).future);
    }

    git.config['pull.rebase'] = 'true';
    expect((await fullReload(1)).pull, isNull);

    git.config.remove('pull.rebase');
    expect((await fullReload(2)).pull, isNotNull);
    // The tips never moved, so the earlier answer stands without git.
    expect(git.inputs, hasLength(1));
  });

  test('a working-tree reload reads no pull setting again', () async {
    final c = container();
    await pullForecast(c);
    final reads = git.configReads;
    data = data.copyWith(working: const []);
    c.invalidate(repoDataProvider(_repo));
    await c.read(repoDataProvider(_repo).future);
    await Future<void>.delayed(Duration.zero);
    await c.read(pullForecastProvider(_repo).future);
    expect(git.configReads, reads);
  });

  test('a working-tree reload reads nothing again', () async {
    final c = container();
    await forecast(c);
    data = data.copyWith(working: const []);
    c.invalidate(repoDataProvider(_repo));
    await c.read(repoDataProvider(_repo).future);
    await Future<void>.delayed(Duration.zero);
    await c.read(mergeForecastProvider(_repo).future);
    expect(git.inputs, hasLength(1));
  });

  group('review prediction', () {
    test('predicts the head into the target', () async {
      final c = container();
      final key = reviewMergeForecastProvider((
        repo: _repo,
        target: _sha(1),
        head: _sha(2),
      ));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      expect(
        await c.read(key.future),
        const MergePrediction(conflicts: ['f.txt']),
      );
      expect(git.inputs.single, '${_sha(1)} ${_sha(2)}\n');
    });

    test('an older git predicts nothing', () async {
      version = 'git version 2.38.0';
      final c = container();
      final key = reviewMergeForecastProvider((
        repo: _repo,
        target: _sha(1),
        head: _sha(2),
      ));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      expect(await c.read(key.future), isNull);
    });
  });

  group('liveForecast', () {
    const conflict = MergePrediction(conflicts: ['f.txt']);
    MergeForecast made() => MergeForecast(
      into: 'main',
      intoTip: _sha(1),
      branches: const {'topic': conflict, 'side': conflict},
      branchTips: {'topic': _sha(2), 'side': _sha(3)},
      pull: conflict,
      upstreamTip: _sha(9),
    );

    test('a forecast still true of the repository is kept whole', () {
      final f = liveForecast(made(), data);
      expect(f.branches.keys, ['topic', 'side']);
      expect(f.pull, conflict);
    });

    test('after a checkout nothing of the old branch shows', () {
      final now = data.copyWith(
        branches: [
          for (final b in data.branches) b.copyWith(current: b.name == 'topic'),
        ],
      );
      final f = liveForecast(made(), now);
      expect(f.branches, isEmpty);
      expect(f.pull, isNull);
    });

    test('switching to a branch at the same commit hides the old answers', () {
      // The tips match, but every answer was about merging into main.
      final now = data.copyWith(
        branches: [
          data.branches.first.copyWith(current: false),
          ...data.branches.skip(1),
          Branch(name: 'twin', current: true, tip: _sha(1)),
        ],
      );
      expect(liveForecast(made(), now).branches, isEmpty);
    });

    test('a commit on the current branch hides the old answers', () {
      final now = data.copyWith(
        branches: [
          data.branches.first.copyWith(tip: _sha(50)),
          ...data.branches.skip(1),
        ],
      );
      expect(liveForecast(made(), now).branches, isEmpty);
    });

    test('a branch that moved loses only its own answer', () {
      final now = data.copyWith(
        branches: [
          for (final b in data.branches)
            b.name == 'topic' ? b.copyWith(tip: _sha(60)) : b,
        ],
      );
      expect(liveForecast(made(), now).branches.keys, ['side']);
    });

    test('a forecast without a tip for a branch shows nothing for it', () {
      final f = liveForecast(
        MergeForecast(
          into: 'main',
          intoTip: _sha(1),
          branches: const {'topic': conflict},
        ),
        data,
      );
      expect(f.branches, isEmpty);
    });

    test('a branch pushed past the cap keeps its answer', () {
      // Fifty branches listed before it: it is no longer predicted next
      // time, but what was worked out for it is still true.
      final now = data.copyWith(
        branches: [
          ...data.branches,
          for (var i = 0; i < kForecastBranches; i++)
            Branch(name: 'a$i', tip: _sha(200 + i)),
        ]..sort((a, b) => a.name.compareTo(b.name)),
      );
      expect(liveForecast(made(), now).branches.keys, contains('topic'));
    });

    test('the pull warning goes as soon as pulling rebases', () {
      expect(liveForecast(made(), data, merges: false).pull, isNull);
      expect(liveForecast(made(), data, merges: false).branches, isNotEmpty);
    });

    test('after a pull the pull warning goes', () {
      final now = data.copyWith(
        branches: [
          data.branches.first.copyWith(behind: 0),
          ...data.branches.skip(1),
        ],
      );
      final f = liveForecast(made(), now);
      expect(f.pull, isNull);
      expect(f.branches, isNotEmpty);
    });
  });

  test('switching to rebase drops the pull warning at once', () async {
    final c = container();
    final sub = c.listen(liveMergeForecastProvider(_repo), (_, _) {});
    addTearDown(sub.close);
    await pullForecast(c);
    await forecast(c);
    expect(c.read(liveMergeForecastProvider(_repo)).pull, isNotNull);

    c.read(settingsProvider.notifier).setPullStrategy('rebase');

    expect(c.read(liveMergeForecastProvider(_repo)).pull, isNull);
    expect(c.read(liveMergeForecastProvider(_repo)).branches, isNotEmpty);
  });
}
