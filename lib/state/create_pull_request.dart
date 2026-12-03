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
/// The template is the repository's: read from origin's copy of the default
/// branch, where the forge itself reads it, so a branch cut before the
/// template existed, or one that edits it, still starts from the one the
/// forge would show. Only when the default branch is unknown or not fetched
/// is it read from the branch being proposed. The commits that make the
/// title are those the branch has and origin's default branch lacks. A part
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
      final base = target == null ? null : 'refs/remotes/origin/$target';
      Future<String?> templateIn(String rev) async {
        final path = pullRequestTemplatePath(
          kind,
          await reader.filesIn(rev, templateFolders(kind)),
        );
        return path == null ? null : reader.fileAt(rev, path);
      }

      String? template;
      var messages = const <CommitMessage>[];
      if (base != null) {
        try {
          template = await templateIn(base);
          messages = await reader.commitMessages(
            base,
            key.rev,
            // Two is enough to tell one commit from several.
            max: 2,
          );
        } on GitException {
          // Origin's default branch is not here yet; the branch stands in.
        }
      }
      if (template == null) {
        try {
          template = await templateIn(key.rev);
        } on GitException {
          // No template; the description starts empty.
        }
      }
      return PullRequestProposal(
        target: target,
        title: suggestPullRequestTitle(key.branch, messages),
        body: suggestPullRequestBody(template: template, messages: messages),
      );
    });

/// A local branch and the name it has on origin.
typedef AheadKey = ({String repoPath, String local, String remoteName});

/// How many commits [AheadKey.local] has that origin's copy of
/// [AheadKey.remoteName] lacks, or null when origin's copy is not here to
/// count against.
///
/// Counted by git rather than taken from the branch list: a branch pushed
/// without tracking has no count there, and one with tracking may have
/// moved on since the list was read.
final localAheadProvider = FutureProvider.autoDispose.family<int?, AheadKey>((
  ref,
  key,
) async {
  final reader = GitReader(ref.watch(gitServiceProvider), key.repoPath);
  try {
    final counts = await reader.aheadBehind(
      'refs/remotes/origin/${key.remoteName}',
      'refs/heads/${key.local}',
    );
    return counts.ahead;
  } on GitException {
    return null;
  } on FormatException {
    return null;
  }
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
