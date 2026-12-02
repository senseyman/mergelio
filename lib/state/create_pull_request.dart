import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/forge/forge_error.dart';
import '../domain/forge/forge_host.dart';
import '../domain/forge/pull_request_proposal.dart';
import '../domain/git/git_providers.dart';
import '../domain/git/git_reader.dart';
import '../domain/git/git_service.dart';
import 'forge.dart';
import 'repo_actions.dart';

/// A request about to be written: the repository, the commit its branch
/// points at here, and the branch's name on origin.
typedef ProposalKey = ({String repoPath, String rev, String branch});

/// What the form for a new request starts out saying.
class PullRequestProposal {
  /// The repository's default branch, or null when the forge did not say.
  final String? target;
  final String title;
  final String body;

  const PullRequestProposal({
    required this.target,
    required this.title,
    required this.body,
  });
}

/// The starting point for a request from [ProposalKey.branch]: target,
/// title and description, as the forge's own form would suggest them.
///
/// The template is read from the commit being proposed, as committed — not
/// the working tree, which may hold an edit nobody has pushed. The commits
/// that make the title are those origin's copy of the target lacks. A part
/// that cannot be read is left out rather than failing the form: the person
/// can still write the request themselves.
final pullRequestProposalProvider = FutureProvider.autoDispose
    .family<PullRequestProposal, ProposalKey>((ref, key) async {
      final forge = await ref.watch(forgeProvider(key.repoPath).future);
      String? target;
      try {
        target = await forge?.defaultBranch();
      } on ForgeError {
        target = null;
      }
      final kind = forge?.host.kind ?? ForgeKind.github;
      final reader = GitReader(ref.watch(gitServiceProvider), key.repoPath);
      String? template;
      var messages = const <CommitMessage>[];
      try {
        final path = pullRequestTemplatePath(
          kind,
          await reader.filesIn(key.rev, templateFolders(kind)),
        );
        if (path != null) template = await reader.fileAt(key.rev, path);
        if (target != null) {
          messages = await reader.commitMessages(
            'refs/remotes/origin/$target',
            key.rev,
            // Two is enough to tell one commit from several.
            max: 2,
          );
        }
      } on GitException {
        // Keeps what was read; the rest stays empty.
      }
      return PullRequestProposal(
        target: target,
        title: suggestPullRequestTitle(key.branch, messages),
        body: suggestPullRequestBody(template: template, messages: messages),
      );
    });

typedef PushBranchForRequest = Future<bool> Function(
  String repoPath,
  String local, {
  required String remoteName,
  required bool setUpstream,
});

/// How a branch reaches origin before a request is opened from it.
///
/// Overridable so a widget test can see what would have been pushed without
/// running git on the host.
final pushBranchForRequestProvider = Provider<PushBranchForRequest>(
  (ref) =>
      (repoPath, local, {required remoteName, required setUpstream}) => ref
          .read(repoActionsProvider(repoPath))
          .pushBranch(local, remoteName: remoteName, setUpstream: setUpstream),
);
