import 'dart:io';

import '../domain/ai/conflict_prompt.dart';
import '../domain/git/conflict.dart';
import '../domain/git/git_service.dart';
import 'merge_session.dart';

/// What git knows about a conflicted file beyond its markers: each conflict's
/// common base, by part index, and the subject of the commit on each side.
class ConflictAiSource {
  final Map<int, List<String>?> bases;
  final String oursIntent;
  final String theirsIntent;
  const ConflictAiSource({
    this.bases = const {},
    this.oursIntent = '',
    this.theirsIntent = '',
  });
}

/// The commit an in-progress operation is bringing in, in the order git
/// would be mid-way through them.
const _incomingRefs = [
  'MERGE_HEAD',
  'CHERRY_PICK_HEAD',
  'REVERT_HEAD',
  'REBASE_HEAD',
];

/// Works out [file]'s bases and both sides' intents. The bases come from
/// redoing the merge with diff3 markers on git's stored versions in a temp
/// folder, so the working file is never touched; when that merge's
/// conflicts do not match the file's, no base is given rather than a wrong
/// one.
Future<ConflictAiSource> conflictAiSource(
  GitService git,
  String repo,
  ConflictFile file,
) async {
  Future<String> subject(String ref) async {
    final r = await git.run([
      'log',
      '-1',
      '--format=%s',
      ref,
      '--',
    ], repoPath: repo);
    return r.ok ? r.out.trim() : '';
  }

  var theirs = '';
  for (final ref in _incomingRefs) {
    final r = await git.run([
      'rev-parse',
      '-q',
      '--verify',
      ref,
    ], repoPath: repo);
    if (r.ok && r.out.trim().isNotEmpty) {
      theirs = await subject(r.out.trim());
      break;
    }
  }
  final indices = file.hunkIndices;
  final bases = await _bases(git, repo, file.path, indices.length);
  return ConflictAiSource(
    bases: {for (var i = 0; i < indices.length; i++) indices[i]: bases[i]},
    oursIntent: await subject('HEAD'),
    theirsIntent: theirs,
  );
}

Future<List<List<String>?>> _bases(
  GitService git,
  String repo,
  String path,
  int expected,
) async {
  final none = List<List<String>?>.filled(expected, null);
  if (expected == 0) return none;
  final staged = await git.run([
    'ls-files',
    '-u',
    '-z',
    '--',
    path,
  ], repoPath: repo);
  if (!staged.ok) return none;
  final shas = <int, String>{};
  for (final entry in staged.stdout.split('\x00')) {
    final tab = entry.indexOf('\t');
    if (tab < 0) continue;
    final f = entry.substring(0, tab).split(' ');
    final stage = f.length < 3 ? null : int.tryParse(f[2]);
    if (stage != null) shas[stage] = f[1];
  }
  if (!shas.containsKey(2) || !shas.containsKey(3)) return none;

  final tmp = await Directory.systemTemp.createTemp('mergelio_conflict_');
  try {
    Future<String> blob(int stage) async {
      final out = File('${tmp.path}/$stage');
      final sha = shas[stage];
      final text = sha == null
          ? ''
          : (await git.run(['cat-file', 'blob', sha], repoPath: repo)).stdout;
      await out.writeAsString(text);
      return out.path;
    }

    final ours = await blob(2);
    final base = await blob(1);
    final theirs = await blob(3);
    // merge-file exits with the number of conflicts, so a non-zero exit is
    // the normal case. The algorithm git's merges use is tried first; an
    // older git without the option gets its default.
    for (final algo in const [
      ['--diff-algorithm=histogram'],
      <String>[],
    ]) {
      final r = await git.run([
        'merge-file',
        '-p',
        '--diff3',
        ...algo,
        ours,
        base,
        theirs,
      ], repoPath: repo);
      if (r.exitCode < 0 || r.exitCode > 127) continue;
      if (r.stdout.isEmpty && r.exitCode != 0) continue;
      return diff3Bases(r.stdout, expected);
    }
    return none;
  } finally {
    await tmp.delete(recursive: true);
  }
}

/// The prompt input for the conflict at part [index] of [file].
ConflictPromptInput conflictAiInput(
  ConflictFile file,
  int index,
  ConflictAiSource source, {
  required String oursLabel,
  required String theirsLabel,
}) {
  final hunk = file.parts[index] as ConflictHunk;
  final (:before, :after) = conflictContext(file.parts, index);
  return ConflictPromptInput(
    path: file.path,
    ours: hunk.ours,
    theirs: hunk.theirs,
    base: hunk.base ?? source.bases[index],
    before: before,
    after: after,
    oursLabel: oursLabel,
    theirsLabel: theirsLabel,
    oursIntent: source.oursIntent,
    theirsIntent: source.theirsIntent,
  );
}
