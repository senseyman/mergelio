import 'forge_host.dart';

// What a new pull request starts out saying, before the person edits it:
// the forge's own template, a title from the commits, and the checks a
// request has to pass before it may be sent.

/// One commit's message, split as git splits it.
typedef CommitMessage = ({String subject, String body});

/// The folders, from the repository root, where [kind] looks for the
/// template a new request starts from. `''` is the top level.
List<String> templateFolders(ForgeKind kind) => switch (kind) {
  ForgeKind.github => const ['', '.github', 'docs'],
  ForgeKind.gitlab => const ['.gitlab/merge_request_templates'],
};

final _githubTemplate = RegExp(
  r'^pull_request_template\.(md|txt)$',
  caseSensitive: false,
);
final _gitlabTemplate = RegExp(r'^default\.md$', caseSensitive: false);

/// Which of [paths] the forge fills a new request from, or null when none.
///
/// GitHub reads `pull_request_template.md` from `.github`, the top level or
/// `docs`, in that order; the folder of several templates is offered only
/// through its own link, never by default, so it is not read here. GitLab
/// fills a new request from the template named `Default`.
String? pullRequestTemplatePath(ForgeKind kind, List<String> paths) {
  final folders = templateFolders(kind);
  final name = kind == ForgeKind.github ? _githubTemplate : _gitlabTemplate;
  // .github outranks the top level on GitHub, though the top level is listed
  // first for reading.
  final order = kind == ForgeKind.github
      ? const ['.github', '', 'docs']
      : folders;
  for (final folder in order) {
    for (final path in paths) {
      final slash = path.lastIndexOf('/');
      final dir = slash < 0 ? '' : path.substring(0, slash);
      if (dir == folder && name.hasMatch(path.substring(slash + 1))) {
        return path;
      }
    }
  }
  return null;
}

/// The title a request from [branch] starts with: the subject of its one
/// commit, or the branch name made readable when there are several — what
/// the forges' own forms suggest.
String suggestPullRequestTitle(String branch, List<CommitMessage> messages) {
  if (messages.length == 1 && messages.single.subject.trim().isNotEmpty) {
    return messages.single.subject.trim();
  }
  final words = branch.replaceAll(RegExp('[-_]+'), ' ').trim();
  if (words.isEmpty) return '';
  return words[0].toUpperCase() + words.substring(1);
}

/// The description a request starts with: the repository's template when it
/// has one, else the body of its one commit, else nothing.
String suggestPullRequestBody({
  required String? template,
  required List<CommitMessage> messages,
}) {
  if (template != null) return template;
  if (messages.length == 1) return messages.single.body.trim();
  return '';
}

final _gitlabDraftMark = RegExp(
  r'^\s*(draft:|\[draft\]|\(draft\))',
  caseSensitive: false,
);

/// [title] as GitLab is told a request is a draft: its API has no draft
/// field, and reads the mark from the start of the title.
String gitlabDraftTitle(String title, {required bool draft}) {
  if (!draft || _gitlabDraftMark.hasMatch(title)) return title;
  return 'Draft: $title';
}

/// What a branch name may not contain, as `git check-ref-format` has it:
/// control characters, space and `~^:?*[\`, `..`, `@{`, an empty part, a
/// part starting with `.` or ending in `.lock`.
final _badInBranch = RegExp(
  r'''[\x00-\x20\x7f~^:?*\[\\]|\.\.|@\{|//|(^|/)\.|\.lock(/|$)''',
);

void _checkBranch(String name, String param) {
  if (name.isEmpty ||
      name == '@' ||
      name.startsWith('-') ||
      name.startsWith('/') ||
      name.endsWith('/') ||
      name.endsWith('.') ||
      _badInBranch.hasMatch(name)) {
    throw ArgumentError.value(name, param, 'not a branch name');
  }
}

/// Checks a new request before it is sent: two real branch names that
/// differ, and a title. Thrown, not returned, so it cannot be mistaken for a
/// sanitiser.
void checkNewPullRequest({
  required String source,
  required String target,
  required String title,
}) {
  _checkBranch(source, 'source');
  _checkBranch(target, 'target');
  if (source == target) {
    throw ArgumentError.value(target, 'target', 'same as the source');
  }
  if (title.trim().isEmpty) {
    throw ArgumentError.value(title, 'title', 'must not be empty');
  }
}
