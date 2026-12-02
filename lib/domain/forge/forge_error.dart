// Why a forge call did not produce data. Each variant exists because it needs
// a different answer from the user: reconnect, wait, check scopes, or retry.

/// A forge request that produced no usable data.
sealed class ForgeError implements Exception {
  const ForgeError();
}

/// The token was rejected. It expired, was revoked, or was never valid.
class ForgeUnauthenticated extends ForgeError {
  const ForgeUnauthenticated();
  @override
  String toString() => 'ForgeUnauthenticated';
}

/// The forge is refusing further requests until [resetAt], which some hosts
/// decline to tell us.
class ForgeRateLimited extends ForgeError {
  final DateTime? resetAt;
  const ForgeRateLimited(this.resetAt);
  @override
  String toString() => 'ForgeRateLimited(resetAt: $resetAt)';
}

/// The resource does not exist, or exists and this token cannot see it. The
/// forge deliberately does not distinguish the two for private resources, so
/// neither does this.
class ForgeNotVisible extends ForgeError {
  const ForgeNotVisible();
  @override
  String toString() => 'ForgeNotVisible';
}

/// The token is accepted, but may not do what was asked here: it lacks a
/// scope, or its owner lacks the role. Only writes report this; a read that
/// is refused is indistinguishable from one that is not visible.
class ForgeForbidden extends ForgeError {
  const ForgeForbidden();
  @override
  String toString() => 'ForgeForbidden';
}

/// The forge understood a write and declined it — approving one's own
/// request, a head that moved, a body too long. [reason] is the forge's own
/// one-line explanation, empty when it gave none.
class ForgeRejected extends ForgeError {
  final int status;
  final String reason;
  const ForgeRejected(this.status, this.reason);
  @override
  String toString() => 'ForgeRejected($status)';
}

/// An approval went through, but the comment sent with it did not. Two
/// requests on forges that record an approval without text; [cause] is why
/// the second one failed. Kept apart from a plain failure because retrying
/// the whole review would approve again and could still lose the comment.
class ForgeApprovedCommentFailed extends ForgeError {
  final ForgeError cause;
  const ForgeApprovedCommentFailed(this.cause);
  @override
  String toString() => 'ForgeApprovedCommentFailed($cause)';
}

/// The forge reads the request's diff between other commits than the review
/// on screen — the head was pushed to, or the target merged in since. A line
/// comment would land on lines nobody looked at, so nothing was written.
class ForgeDiffMoved extends ForgeError {
  const ForgeDiffMoved();
  @override
  String toString() => 'ForgeDiffMoved';
}

/// GitLab holds unpublished draft comments of this person's on the request,
/// written elsewhere. Publishing a review there sends every one of them, so
/// nothing was written: they are published or deleted on GitLab first.
class ForgeDraftsPending extends ForgeError {
  const ForgeDraftsPending();
  @override
  String toString() => 'ForgeDraftsPending';
}

/// The request never reached the forge.
///
/// [detail] is echoed verbatim by [toString], so whatever constructs this
/// must never put a token or other secret into it.
class ForgeOffline extends ForgeError {
  final String detail;
  const ForgeOffline(this.detail);
  @override
  String toString() => 'ForgeOffline($detail)';
}

/// The forge answered, badly.
class ForgeServerFault extends ForgeError {
  final int status;
  const ForgeServerFault(this.status);
  @override
  String toString() => 'ForgeServerFault($status)';
}

/// The forge answered with something this version cannot read.
///
/// [detail] is echoed verbatim by [toString], so whatever constructs this
/// must never put a token or other secret into it.
class ForgeMalformed extends ForgeError {
  final String detail;
  const ForgeMalformed(this.detail);
  @override
  String toString() => 'ForgeMalformed($detail)';
}

/// Header carrying the epoch second a rate limit lifts. GitHub and GitLab
/// spell it differently and a response may carry either.
const _resetHeaders = ['x-ratelimit-reset', 'ratelimit-reset'];

DateTime? _resetAt(Map<String, String> headers) {
  for (final name in _resetHeaders) {
    final raw = headers[name];
    if (raw == null) continue;
    final seconds = int.tryParse(raw.trim());
    if (seconds == null) continue;
    return DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true);
  }
  return null;
}

bool _limitExhausted(Map<String, String> headers) {
  for (final name in ['x-ratelimit-remaining', 'ratelimit-remaining']) {
    if (int.tryParse(headers[name]?.trim() ?? '') == 0) return true;
  }
  return false;
}

/// The failure a non-success [status] represents. [headers] must be keyed in
/// lower case, as an HTTP response's headers already are.
///
/// Only call this for a status that is not a success: there is no variant for
/// one, and inventing a failure for a 200 would hide real data.
ForgeError forgeErrorForStatus(int status, Map<String, String> headers) {
  assert(
    status >= 300,
    'forgeErrorForStatus expects a non-success status, got $status',
  );
  if (status == 401) return const ForgeUnauthenticated();
  if (status == 429) return ForgeRateLimited(_resetAt(headers));
  if (status == 403) {
    // A 403 means either "you have spent your quota" or "your token is not
    // allowed here". Only the headers tell them apart, and sending someone to
    // wait out a limit they have not hit wastes their time. GitHub sends
    // x-ratelimit-reset on every REST response, including a scope or SSO
    // 403, so that header's mere presence cannot be the signal — only
    // exhaustion, or a host that names a wait explicitly via Retry-After, is.
    if (_limitExhausted(headers) || headers.containsKey('retry-after')) {
      return ForgeRateLimited(_resetAt(headers));
    }
    return const ForgeNotVisible();
  }
  if (status == 404) return const ForgeNotVisible();
  return ForgeServerFault(status);
}
