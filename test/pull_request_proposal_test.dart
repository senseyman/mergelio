import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/pull_request_proposal.dart';

void main() {
  group('pullRequestTemplatePath', () {
    test('GitHub prefers .github, then the top level, then docs', () {
      const all = [
        'pull_request_template.md',
        'docs/pull_request_template.md',
        '.github/pull_request_template.md',
      ];
      expect(
        pullRequestTemplatePath(ForgeKind.github, all),
        '.github/pull_request_template.md',
      );
      expect(
        pullRequestTemplatePath(ForgeKind.github, all.sublist(0, 2)),
        'pull_request_template.md',
      );
      expect(
        pullRequestTemplatePath(ForgeKind.github, all.sublist(1, 2)),
        'docs/pull_request_template.md',
      );
    });

    test('GitHub matches the file name in any case, .md or .txt', () {
      expect(
        pullRequestTemplatePath(ForgeKind.github, const [
          '.github/PULL_REQUEST_TEMPLATE.md',
        ]),
        '.github/PULL_REQUEST_TEMPLATE.md',
      );
      expect(
        pullRequestTemplatePath(ForgeKind.github, const [
          'Pull_Request_Template.txt',
        ]),
        'Pull_Request_Template.txt',
      );
    });

    test('GitHub ignores look-alikes and the multi-template folder', () {
      expect(
        pullRequestTemplatePath(ForgeKind.github, const [
          '.github/PULL_REQUEST_TEMPLATE',
          'src/pull_request_template.md',
          '.github/pull_request_template.md.bak',
          'my_pull_request_template.md',
        ]),
        isNull,
      );
    });

    test('GitLab uses its Default merge request template only', () {
      expect(
        pullRequestTemplatePath(ForgeKind.gitlab, const [
          '.gitlab/merge_request_templates/Bug.md',
          '.gitlab/merge_request_templates/Default.md',
        ]),
        '.gitlab/merge_request_templates/Default.md',
      );
      expect(
        pullRequestTemplatePath(ForgeKind.gitlab, const [
          '.gitlab/merge_request_templates/Bug.md',
          '.github/pull_request_template.md',
        ]),
        isNull,
      );
    });

    test('GitHub does not read a GitLab template', () {
      expect(
        pullRequestTemplatePath(ForgeKind.github, const [
          '.gitlab/merge_request_templates/Default.md',
        ]),
        isNull,
      );
    });
  });

  group('templateFolders', () {
    test('names every folder the chooser looks in, top level first', () {
      expect(templateFolders(ForgeKind.github), ['', '.github', 'docs']);
      expect(templateFolders(ForgeKind.gitlab), [
        '.gitlab/merge_request_templates',
      ]);
    });
  });

  group('suggestPullRequestTitle', () {
    test('one commit gives its subject', () {
      expect(
        suggestPullRequestTitle('feat/x', const [
          (subject: 'Add the thing', body: ''),
        ]),
        'Add the thing',
      );
    });

    test('several commits give the branch name, made readable', () {
      const two = [(subject: 'a', body: ''), (subject: 'b', body: '')];
      expect(
        suggestPullRequestTitle('feat/add-the_thing', two),
        'Feat/add the thing',
      );
      expect(suggestPullRequestTitle('fix', const []), 'Fix');
    });

    test('a blank subject falls back to the branch name', () {
      expect(
        suggestPullRequestTitle('wip', const [(subject: '  ', body: '')]),
        'Wip',
      );
    });
  });

  group('suggestPullRequestBody', () {
    test('a template wins over a lone commit\'s body', () {
      expect(
        suggestPullRequestBody(
          template: '## What\n',
          messages: const [(subject: 's', body: 'why')],
        ),
        '## What\n',
      );
    });

    test('with no template, a lone commit\'s body', () {
      expect(
        suggestPullRequestBody(
          template: null,
          messages: const [(subject: 's', body: 'why\n')],
        ),
        'why',
      );
    });

    test('several commits and no template leave it empty', () {
      expect(
        suggestPullRequestBody(
          template: null,
          messages: const [
            (subject: 'a', body: 'x'),
            (subject: 'b', body: 'y'),
          ],
        ),
        '',
      );
    });
  });

  group('gitlabDraftTitle', () {
    test('marks a draft with GitLab\'s prefix', () {
      expect(gitlabDraftTitle('Add it', draft: true), 'Draft: Add it');
    });

    test('leaves a title alone when it is not a draft', () {
      expect(gitlabDraftTitle('Add it', draft: false), 'Add it');
    });

    test('does not mark a title twice', () {
      for (final t in ['Draft: x', 'draft: x', '[Draft] x', '(draft) x']) {
        expect(gitlabDraftTitle(t, draft: true), t);
      }
    });
  });

  group('checkNewPullRequest', () {
    test('accepts an ordinary request', () {
      checkNewPullRequest(source: 'feat/x', target: 'main', title: 'T');
      checkNewPullRequest(
        source: 'a.b/c@d',
        target: 'v1.lock-free',
        title: 'T',
      );
    });

    test('refuses an empty title', () {
      expect(
        () => checkNewPullRequest(source: 'a', target: 'main', title: '  '),
        throwsArgumentError,
      );
    });

    test('refuses a request into its own branch', () {
      expect(
        () => checkNewPullRequest(source: 'main', target: 'main', title: 'T'),
        throwsArgumentError,
      );
    });

    test('refuses a branch name git would not make', () {
      for (final bad in [
        '',
        'a..b',
        'a b',
        '-x',
        'a/',
        'a~1',
        'a:b',
        '.hidden',
        'a/.b',
        '@',
        'a.lock/b',
      ]) {
        expect(
          () => checkNewPullRequest(source: bad, target: 'main', title: 'T'),
          throwsArgumentError,
          reason: bad,
        );
        expect(
          () => checkNewPullRequest(source: 'a', target: bad, title: 'T'),
          throwsArgumentError,
          reason: bad,
        );
      }
    });
  });
}
