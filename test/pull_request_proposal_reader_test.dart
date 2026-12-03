import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_reader.dart';
import 'package:mergelio/domain/git/git_service.dart';

void main() {
  late Directory dir;
  const svc = SystemGitService();

  Future<String> g(List<String> args) async {
    final r = await svc.run(args, repoPath: dir.path);
    if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
    return r.out;
  }

  Future<void> commit(String message, Map<String, String> files) async {
    for (final MapEntry(:key, :value) in files.entries) {
      final f = File('${dir.path}/$key');
      f.parent.createSync(recursive: true);
      f.writeAsStringSync(value);
    }
    await g(['add', '-A']);
    await g(['commit', '-q', '--no-verify', '--allow-empty', '-m', message]);
  }

  GitReader reader() => GitReader(svc, dir.path);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_pr_proposal_');
    await g(['init', '-q', '-b', 'main']);
    await g(['config', 'user.name', 'T']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'commit.gpgSign', 'false']);
    await commit('root', {
      'README.md': 'x',
      '.github/pull_request_template.md': '## What\n',
      '.github/workflows/ci.yml': 'on: push\n',
      'docs/guide.md': 'g',
    });
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  group('filesIn', () {
    test('lists what sits directly in each folder, top level as ""', () async {
      final files = await reader().filesIn('main', const [
        '',
        '.github',
        'docs',
      ]);
      expect(
        files,
        containsAll([
          'README.md',
          '.github/pull_request_template.md',
          'docs/guide.md',
        ]),
      );
      // Not recursive: a template is never nested deeper.
      expect(files, isNot(contains('.github/workflows/ci.yml')));
      // Folders are not files to read.
      expect(files, isNot(contains('.github')));
      expect(files, isNot(contains('.github/workflows')));
    });

    test('a folder the commit lacks is no error', () async {
      expect(
        await reader().filesIn('main', const [
          '.gitlab/merge_request_templates',
        ]),
        isEmpty,
      );
    });

    test('reads the named revision, not the working tree', () async {
      File('${dir.path}/pull_request_template.md').writeAsStringSync('new');
      expect(
        await reader().filesIn('main', const ['']),
        isNot(contains('pull_request_template.md')),
      );
    });
  });

  group('fileAt', () {
    test('reads a file as committed at the revision', () async {
      File('${dir.path}/.github/pull_request_template.md')
          .writeAsStringSync('edited, not committed');
      expect(
        await reader().fileAt('main', '.github/pull_request_template.md'),
        '## What\n',
      );
    });

    test('a missing file is null', () async {
      expect(await reader().fileAt('main', 'nope.md'), isNull);
    });

    test('a file over the limit is null rather than cut', () async {
      expect(
        await reader().fileAt(
          'main',
          '.github/pull_request_template.md',
          maxBytes: 3,
        ),
        isNull,
      );
    });
  });

  group('commitMessages', () {
    test('what the branch has that the base lacks, newest first', () async {
      await g(['checkout', '-q', '-b', 'feat']);
      await commit('first\n\nwhy one', {});
      await commit('second', {});

      final messages = await reader().commitMessages('main', 'feat', max: 5);
      expect(messages.map((m) => m.subject), ['second', 'first']);
      expect(messages.last.body, 'why one');
    });

    test('stops at max', () async {
      await g(['checkout', '-q', '-b', 'feat']);
      await commit('a', {});
      await commit('b', {});
      await commit('c', {});
      expect(
        await reader().commitMessages('main', 'feat', max: 2),
        hasLength(2),
      );
    });

    test('a base that does not resolve gives nothing', () async {
      expect(
        await reader().commitMessages('origin/main', 'main', max: 2),
        isEmpty,
      );
    });
  });
}
