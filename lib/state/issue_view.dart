import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/forge/forge_error.dart';
import '../domain/forge/models.dart';
import 'forge.dart';
import 'forge_actions.dart';

/// Which issue of which repository is open in the centre column.
typedef IssueTarget = ({String repoPath, int number});

/// The issue open in the centre column, or null for none. One value for the
/// whole app, not one per repository: switching to another tab only hides
/// it, and opening an issue or a review anywhere replaces it.
final issueTargetProvider = StateProvider<IssueTarget?>((_) => null);

/// One issue with its description, or null when the repository no longer
/// resolves to a forge.
///
/// AutoDispose, and never invalidated by the action layer: it is read once
/// per opened issue, closing the view is what lets it go, and the view's own
/// refresh control is the only thing that reads it again.
final issueDetailProvider = FutureProvider.family
    .autoDispose<IssueDetail?, IssueTarget>((ref, target) async {
      final forge = await ref.watch(forgeProvider(target.repoPath).future);
      if (forge == null) return null;
      return forge.issue(target.number);
    });

/// Every comment on an issue, oldest first. Null when the repository no
/// longer resolves to a forge.
///
/// Read once per opened issue. The result outlives its last listener until
/// the centre column stops showing this issue, so nothing that rebuilds the
/// view in the meantime costs a request; the view's refresh reads it again.
final issueConversationProvider = FutureProvider.family
    .autoDispose<Conversation?, IssueTarget>((ref, target) async {
      final link = ref.keepAlive();
      ref.listen(issueTargetProvider, (_, next) {
        if (next != target) link.close();
      });
      // Read for an issue that is not on screen, nothing would ever let it
      // go; such a read lives only as long as its listeners.
      if (ref.read(issueTargetProvider) != target) link.close();
      final forge = await ref.watch(forgeProvider(target.repoPath).future);
      if (forge == null) return null;
      return forge.issueConversation(target.number);
    });

/// The labels an issue on [path]'s repository can carry, read when they are
/// about to be edited. Fails with [ForgeNotVisible] when the repository has
/// no forge that takes writes.
///
/// AutoDispose: read fresh each time the labels are edited, since one made
/// on the forge in the meantime should be on offer.
final issueLabelChoicesProvider = FutureProvider.family
    .autoDispose<List<String>, String>((ref, path) async {
      final actions = await ref.watch(forgeActionsProvider(path).future);
      if (actions == null) throw const ForgeNotVisible();
      return actions.issueLabels();
    });
