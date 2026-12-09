import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/rebase_plan.dart';

RebaseStep _c(String sha, RebaseAction a) => RebaseStep(sha, a);

List<String> _todo(
  List<RebaseStep> steps, {
  Map<String, List<String>> updateRefs = const {},
}) => buildRebaseTodo(
  steps,
  updateRefs: updateRefs,
  markSquashGroups: true,
).trim().split('\n');

void main() {
  test('a marker follows the last commit folded into a squash group', () {
    expect(
      _todo([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.squash),
        _c('c', RebaseAction.fixup),
        _c('d', RebaseAction.pick),
      ]),
      ['pick a', 'squash b', 'fixup c', kAiSquashMarkerExec, 'pick d'],
    );
  });

  test('fixup-only groups and plain picks get none', () {
    expect(
      _todo([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.fixup),
        _c('c', RebaseAction.pick),
      ]),
      ['pick a', 'fixup b', 'pick c'],
    );
  });

  test('every squash group gets its own marker', () {
    expect(
      _todo([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.squash),
        _c('c', RebaseAction.pick),
        _c('d', RebaseAction.squash),
      ]),
      [
        'pick a',
        'squash b',
        kAiSquashMarkerExec,
        'pick c',
        'squash d',
        kAiSquashMarkerExec,
      ],
    );
  });

  test('a dropped commit or an exec inside a group does not end it', () {
    expect(
      _todo([
        _c('a', RebaseAction.pick),
        _c('x', RebaseAction.drop),
        _c('b', RebaseAction.squash),
        const RebaseStep.exec('make test', id: 'e1'),
        _c('c', RebaseAction.fixup),
        _c('d', RebaseAction.pick),
      ]),
      [
        'pick a',
        'squash b',
        'exec make test',
        'fixup c',
        kAiSquashMarkerExec,
        'pick d',
      ],
    );
  });

  test('with a stacked branch the marker still follows the group', () {
    final lines = _todo(
      [
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.squash),
        _c('c', RebaseAction.pick),
      ],
      updateRefs: {
        'b': ['topic'],
      },
    );
    expect(
      lines.indexOf(kAiSquashMarkerExec),
      greaterThan(lines.indexOf('squash b')),
    );
    expect(
      lines.indexOf(kAiSquashMarkerExec),
      lessThan(lines.indexOf('pick c')),
    );
    expect(lines.where((l) => l == kAiSquashMarkerExec), hasLength(1));
  });

  test('off by default', () {
    expect(
      buildRebaseTodo([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.squash),
      ]),
      isNot(contains(kAiSquashMarkerExec)),
    );
  });

  test('the marker is not a command the user typed', () {
    final todo = buildRebaseTodo([
      _c('a', RebaseAction.pick),
      _c('b', RebaseAction.squash),
    ], markSquashGroups: true);
    expect(todoRunsUserExec(todo), isFalse);
  });

  test('planHasSquashGroup', () {
    expect(
      planHasSquashGroup([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.squash),
      ]),
      isTrue,
    );
    expect(
      planHasSquashGroup([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.fixup),
      ]),
      isFalse,
    );
    expect(
      planHasSquashGroup([
        _c('a', RebaseAction.pick),
        _c('b', RebaseAction.drop),
      ]),
      isFalse,
    );
  });

  test('the marker writes HEAD to a file inside the git directory', () {
    expect(kAiSquashMarkerExec, startsWith('exec git rev-parse HEAD >> '));
    expect(kAiSquashMarkerExec, contains('--git-path $kAiSquashMarkerFile'));
  });
}
