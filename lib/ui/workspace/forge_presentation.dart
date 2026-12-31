import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_host.dart';
import '../../domain/forge/forge_server.dart';
import '../../domain/forge/models.dart';
import '../../domain/git/models.dart';
import '../../l10n/gen/app_localizations.dart';

/// What a row draws for its CI state.
///
/// This is deliberately not the same enum as [ChecksOverall]: the summary
/// distinguishes outcomes the badge draws identically, and keeping them apart
/// means a new forge outcome cannot silently acquire a colour.
enum CheckBadge { none, running, success, failure, mixed }

/// The badge for [summary], or [CheckBadge.none] when a pull request has no CI
/// at all. Anything other than an all-green summary is never [CheckBadge.success].
CheckBadge checkBadgeFor(ChecksSummary? summary) {
  if (summary == null) return CheckBadge.none;
  return switch (summary.overall) {
    ChecksOverall.none => CheckBadge.none,
    ChecksOverall.running => CheckBadge.running,
    ChecksOverall.success => CheckBadge.success,
    ChecksOverall.failure => CheckBadge.failure,
    ChecksOverall.mixed => CheckBadge.mixed,
  };
}

/// What to show a person when a forge read failed.
///
/// Every branch returns this file's own words. The detail carried by
/// [ForgeOffline] and [ForgeMalformed] is deliberately dropped: it is written
/// for a log, and echoing it into the interface is how a secret eventually
/// reaches a screenshot. [server] says which installation answered, so the
/// sentence names the one a person would actually go reconnect — by host,
/// when there is more than one of a kind.
String forgePanelMessage(Object error, AppLocalizations l, ForgeServer server) {
  final forge = forgeServerDisplayName(server);
  if (error is ForgeUnauthenticated) return l.forgeErrUnauthenticated(forge);
  if (error is ForgeRateLimited) {
    final at = error.resetAt;
    if (at == null) return l.forgeErrRateLimitedSoon(forge);
    final local = at.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return l.forgeErrRateLimited(forge, '$hh:$mm');
  }
  if (error is ForgeNotVisible) return l.forgeErrNotVisible(forge);
  if (error is ForgeOffline) return l.forgeErrOffline(forge);
  if (error is ForgeServerFault) return l.forgeErrServer(forge, error.status);
  return l.forgeErrMalformed(forge);
}

/// What to show when a job's log could not be read.
///
/// GitHub serves job logs only to an authenticated caller, even on a public
/// repository, and refuses an anonymous one as if the repository were
/// hidden. Without a token ([signedIn] false) that refusal is not about a
/// token's reach, so the message says a connected account is needed and
/// where to connect one. Every other failure reads as [forgePanelMessage].
String ciLogFailureMessage(
  Object error,
  AppLocalizations l,
  ForgeServer server, {
  required bool signedIn,
}) {
  if (!signedIn &&
      (error is ForgeNotVisible || error is ForgeUnauthenticated)) {
    return l.ciLogNeedsToken(forgeServerDisplayName(server));
  }
  return forgePanelMessage(error, l, server);
}

/// Where a person goes to read pull request (merge request) [number] on the
/// web.
///
/// Built from the repository's own coordinates and an integer, never from a
/// URL the forge sent back, so no response can decide where the browser
/// opens. The two forges spell the path differently, and GitLab's `/-/`
/// separator is what keeps a group named `issues` from colliding with the
/// route.
Uri pullRequestWebUrl(ForgeHost host, int number) => switch (host.kind) {
  ForgeKind.github => host.server.web(
    '/${host.owner}/${host.repo}/pull/$number',
  ),
  ForgeKind.gitlab => host.server.web(
    '/${host.owner}/${host.repo}/-/merge_requests/$number',
  ),
};

/// Where a person goes to read issue [number] on the web.
///
/// Built the same way, and from the same local coordinates, as
/// [pullRequestWebUrl] — but never down the same path: a forge numbers
/// issues and pull requests in one sequence yet serves them from separate
/// URLs, so an issue sent to the pull path opens a different page.
Uri issueWebUrl(ForgeHost host, int number) => switch (host.kind) {
  ForgeKind.github => host.server.web(
    '/${host.owner}/${host.repo}/issues/$number',
  ),
  ForgeKind.gitlab => host.server.web(
    '/${host.owner}/${host.repo}/-/issues/$number',
  ),
};

/// Where a person opens a new issue on the web, built from the repository's
/// own coordinates like [issueWebUrl].
Uri newIssueWebUrl(ForgeHost host) => switch (host.kind) {
  ForgeKind.github => host.server.web('/${host.owner}/${host.repo}/issues/new'),
  ForgeKind.gitlab => host.server.web(
    '/${host.owner}/${host.repo}/-/issues/new',
  ),
};

/// The name [upstream] carries on `origin`, or null when it tracks nothing
/// there.
///
/// The forge is resolved from origin, so only a branch pushed to origin has
/// anything to propose on it. A branch tracking another remote — a fork, a
/// mirror — would open a compare page for a branch that may not exist there.
String? forgeSourceBranch(String upstream) {
  const prefix = 'origin/';
  if (!upstream.startsWith(prefix)) return null;
  final name = upstream.substring(prefix.length);
  return name.isEmpty ? null : name;
}

/// What has to reach origin before a request from a branch can be opened.
enum PushFirst {
  /// Origin has the branch as it is here, as far as can be told.
  none,

  /// Origin has the branch, but not its newest commits.
  ahead,

  /// Origin does not have the branch at all.
  publish,
}

/// The branch on origin a request from [branch] proposes, and what must be
/// pushed first; null when the branch tracks another remote, which the
/// forge — resolved from origin — may know nothing about.
///
/// An upstream on origin counts only while [remoteBranches] still lists it:
/// git keeps naming an upstream after the remote branch is deleted —
/// routinely, once its request merges. One that is gone is published again
/// under its own name, so the branch keeps tracking what it tracked, and is
/// never swapped for a same-named origin branch, which would propose other
/// commits. A branch with no
/// upstream whose name origin has was pushed without `-u`; how far ahead it
/// is cannot be told, so nothing is pushed for it.
({String name, PushFirst push})? proposalSource(
  Branch branch,
  List<RemoteBranch> remoteBranches,
) {
  final tracked = branch.upstream.isNotEmpty;
  final name = tracked ? forgeSourceBranch(branch.upstream) : branch.name;
  if (name == null) return null;
  final onOrigin = remoteBranches.any(
    (rb) => rb.remote == 'origin' && rb.branch == name,
  );
  final push = !onOrigin
      ? PushFirst.publish
      : tracked && branch.ahead > 0
      ? PushFirst.ahead
      : PushFirst.none;
  return (name: name, push: push);
}

/// Where a person goes to open a pull request (merge request) from
/// [sourceBranch] into the repository's default branch, or null when the
/// branch cannot be addressed safely.
///
/// Opens the forge's own form rather than creating anything: no token is
/// involved, and the person still chooses the target, title and reviewers
/// there.
///
/// GitHub takes the branch in the path, slashes literal. [Uri] escapes
/// what a path cannot carry (`#`, `%`), but resolves an empty, `.` or `..`
/// segment into a path outside the repository, so those are refused. GitLab
/// takes the branch as a query parameter, which [Uri] encodes in full.
Uri? newPullRequestWebUrl(ForgeHost host, String sourceBranch) {
  if (sourceBranch.isEmpty) return null;
  switch (host.kind) {
    case ForgeKind.github:
      final segments = sourceBranch.split('/');
      if (segments.any((s) => s.isEmpty || s == '.' || s == '..')) {
        return null;
      }
      return host.server.web(
        '/${host.owner}/${host.repo}/compare/$sourceBranch',
        {'expand': '1'},
      );
    case ForgeKind.gitlab:
      return host.server.web(
        '/${host.owner}/${host.repo}/-/merge_requests/new',
        {'merge_request[source_branch]': sourceBranch},
      );
  }
}

/// The forge's own name, for a sentence that has to say which one answered.
///
/// Not localized: these are product names, and translating them would name
/// something that does not exist.
String forgeDisplayName(ForgeKind kind) => switch (kind) {
  ForgeKind.github => 'GitHub',
  ForgeKind.gitlab => 'GitLab',
};

/// The name a sentence uses for [server]: the product alone for the public
/// clouds, the product and host for a self-hosted installation, so a message
/// about one of two GitHub servers says which.
///
/// Not localized: these are product names and host names.
String forgeServerDisplayName(ForgeServer server) {
  if (server.isCloud) return forgeDisplayName(server.kind);
  final product = switch (server.kind) {
    ForgeKind.github => 'GitHub Enterprise',
    ForgeKind.gitlab => 'GitLab',
  };
  return '$product (${server.credentialHost})';
}

/// What a forge section says while no token is connected. The clouds quote
/// their own published limits; a self-hosted server sets its own, so quoting
/// a cloud's figure there would be a guess presented as fact.
String forgeConnectHintFor(AppLocalizations l, ForgeServer server) {
  if (!server.isCloud) return l.forgeConnectHintSelfHosted;
  return server.kind == ForgeKind.gitlab
      ? l.forgeConnectHintGitlab
      : l.forgeConnectHint;
}

/// How a forge row opens its web page.
///
/// Overridable so a test can watch what would have been opened, or force a
/// failure, without a real browser launch reaching a platform channel that a
/// widget test cannot answer. Shared by every forge section, so a row's tap
/// behaves the same wherever it lives.
final forgeLaunchUrlProvider = Provider<Future<bool> Function(Uri)>(
  (ref) => launchUrl,
);

/// One line of muted text standing in for rows: a hint, or a panel's error
/// in the words [forgePanelMessage] chose.
///
/// Shared so every forge section says its piece the same way. They were
/// separate copies once, identical by coincidence rather than by contract.
class ForgeMessageRow extends StatelessWidget {
  final String text;

  const ForgeMessageRow({super.key, required this.text});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    child: Text(
      text,
      style: TextStyle(color: context.tokens.textMuted, fontSize: 12),
    ),
  );
}

/// What a forge section shows while its first read is in flight.
///
/// Two faint bars per row in the shape of the rows about to arrive — a
/// title over a shorter meta line — breathing slowly rather than spinning,
/// so the section reads as "filling in" instead of "busy". Holds still when
/// the system asks for reduced motion.
class ForgeLoadingRow extends StatefulWidget {
  const ForgeLoadingRow({super.key});

  @override
  State<ForgeLoadingRow> createState() => _ForgeLoadingRowState();
}

class _ForgeLoadingRowState extends State<ForgeLoadingRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
    value: 0.5,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fill = context.tokens.textFaint.withValues(alpha: 0.22);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, child) => Opacity(
          opacity: 0.45 + 0.55 * Curves.easeInOut.transform(_pulse.value),
          child: child,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PlaceholderRow(fill: fill, title: 0.72, meta: 0.44),
            const SizedBox(height: 12),
            _PlaceholderRow(fill: fill, title: 0.56, meta: 0.32),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderRow extends StatelessWidget {
  final Color fill;
  final double title;
  final double meta;

  const _PlaceholderRow({
    required this.fill,
    required this.title,
    required this.meta,
  });

  Widget _bar(double widthFactor, double height) => FractionallySizedBox(
    widthFactor: widthFactor,
    alignment: Alignment.centerLeft,
    child: Container(
      height: height,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [_bar(title, 8), const SizedBox(height: 6), _bar(meta, 6)],
  );
}

/// How long ago [at] was, in the shortest form that still says something.
///
/// Deliberately terser than the prose the fetch prompt uses: this sits in a
/// sidebar row beside an author and, on a pull request, two branch names,
/// and the sidebar starts at 264 logical pixels. The largest whole unit
/// wins, so ninety minutes reads as an hour.
///
/// A timestamp ahead of this machine's clock reads as [forgeAgoNow] rather
/// than a negative age — forge and client clocks disagree routinely, and a
/// row claiming "-3h" would be worse than one admitting nothing. That falls
/// out of the first test rather than needing its own: a negative duration
/// has negative minutes, which is under one.
/// [now] exists so the boundaries are testable to the second. Reading the
/// clock inside made the unit changeovers reachable only by a test that
/// waited for them.
String? forgeAgo(AppLocalizations l, DateTime? at, {DateTime? now}) {
  if (at == null) return null;
  final d = (now ?? DateTime.now()).difference(at);
  if (d.inMinutes < 1) return l.forgeAgoNow;
  if (d.inHours < 1) return l.forgeAgoMinutes(d.inMinutes);
  if (d.inDays < 1) return l.forgeAgoHours(d.inHours);
  return l.forgeAgoDays(d.inDays);
}

/// How a pull request's branches read on one line.
///
/// Names the target only when it is not the repository's trunk. Nearly every
/// request targets the trunk, so spelling it out on every row spends the
/// widest field in the line saying nothing — while the request that targets
/// a release branch is exactly the one worth noticing.
///
/// With [defaultBranch] unknown both are named: a redundant arrow costs a
/// little width, and guessing costs the reader the case that mattered.
String forgeBranchLabel(PullRequest pr, String? defaultBranch) =>
    pr.targetBranch == defaultBranch
    ? pr.sourceBranch
    : '${pr.sourceBranch} → ${pr.targetBranch}';

/// Joins a row's secondary facts, skipping whatever the forge left out.
///
/// One string rather than a row of widgets, so a long branch name ellipsises
/// instead of overflowing — the failure this sidebar has produced before.
/// Callers order the parts shortest-first for that reason: what runs off the
/// end is the tail.
String forgeMetaLine(List<String?> parts) =>
    parts.whereType<String>().where((p) => p.isNotEmpty).join(' · ');

/// The checks that failed on a ref, which are the only ones worth a row's
/// height. A reader looking at a red badge wants the name to open, not the
/// eleven jobs that passed.
///
/// Already in memory: the panel fetches full summaries to decide the badge,
/// so showing these costs no further requests.
List<CheckRun> forgeFailedRuns(ChecksSummary? summary) =>
    summary?.runs.where((r) => r.state == CheckState.failure).toList() ??
    const [];
