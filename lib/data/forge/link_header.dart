// Paging for an API that reports where the next page lives in a Link header
// rather than in the body. The header is a comma-separated list of
// `<url>; rel="name"` sections, and only the `next` one matters here.

/// Section of a Link header: the bracketed URL, then its parameters.
final _section = RegExp(r'<([^>]*)>\s*;\s*(.*)');

/// A `rel` parameter's value, quoted with either kind of quote or bare.
final _rel = RegExp(
  r'''rel\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s,;]+))''',
  caseSensitive: false,
);

/// Whether the `rel` parameter in [params] is exactly `next`, not merely
/// prefixed with it. A server should not be able to steer the pager by
/// naming a rel like `nextish`.
bool _isNextRel(String params) {
  final match = _rel.firstMatch(params);
  if (match == null) return false;
  final value = match.group(1) ?? match.group(2) ?? match.group(3);
  return value?.toLowerCase() == 'next';
}

/// Splits a Link header into its `<url>; rel="..."` sections.
///
/// A plain `header.split(',')` would also split on a comma that is part of
/// the URL itself (a query string cursor, say), cutting that section — and
/// every URL after it — in two before either half ever reaches [_section].
/// Commas only separate sections outside the angle brackets, so this only
/// ever splits there, tracking bracket depth rather than assuming the URL
/// contains no `<` or `>` of its own.
List<String> _splitSections(String header) {
  final sections = <String>[];
  final current = StringBuffer();
  var depth = 0;
  for (final rune in header.runes) {
    final char = String.fromCharCode(rune);
    if (char == '<') {
      depth++;
    } else if (char == '>' && depth > 0) {
      depth--;
    }
    if (char == ',' && depth == 0) {
      sections.add(current.toString());
      current.clear();
    } else {
      current.write(char);
    }
  }
  sections.add(current.toString());
  return sections;
}

/// The URL of the next page named by [linkHeader], or null when the header is
/// absent, names no next page, or names one that cannot be used.
///
/// [requestedFrom] is the URL whose response carried [linkHeader]. A next page
/// is only usable when it sits on that same host and port, because the caller
/// will fetch it under the token it chose for that host. The parameter is
/// required rather than optional so that a new pager cannot be written that
/// quietly skips the check.
///
/// Anything unparseable is skipped rather than raised: a paging header is not
/// worth failing a request that already returned its first page. A header
/// pointing somewhere else is treated the same way — it ends paging with the
/// rows already in hand rather than raising, since a response naming another
/// host is not something the person did.
/// Whether [linkHeader] names a next page at all, usable or not.
///
/// [nextPageUrl] refuses links it will not follow, and its null then means
/// two different things: there is nothing more, or there is more that this
/// caller will not fetch. A pager that has to say when rows were left behind
/// needs this to tell them apart.
bool hasNextLink(String? linkHeader) {
  final header = linkHeader?.trim() ?? '';
  if (header.isEmpty) return false;
  for (final part in _splitSections(header)) {
    final match = _section.firstMatch(part.trim());
    if (match != null && _isNextRel(match.group(2)!)) return true;
  }
  return false;
}

Uri? nextPageUrl(String? linkHeader, {required Uri requestedFrom}) {
  final header = linkHeader?.trim() ?? '';
  if (header.isEmpty) return null;

  for (final part in _splitSections(header)) {
    final match = _section.firstMatch(part.trim());
    if (match == null) continue;
    if (!_isNextRel(match.group(2)!)) continue;
    final url = Uri.tryParse(match.group(1)!.trim());
    // The server chooses this URL, so it gets the same transport rule every
    // other call gets: https or nothing.
    if (url == null || url.scheme != 'https' || !url.hasAuthority) return null;
    // Whoever answered a request can also name where the next page lives, so
    // an unchecked next link is a way to point the caller's credentials at
    // any host at all — the same hazard a followed redirect would be. Host
    // comparison is case-insensitive because host names are; the port is
    // compared too, so a link cannot move the call to a different service on
    // the same machine.
    if (url.host.toLowerCase() != requestedFrom.host.toLowerCase() ||
        url.port != requestedFrom.port) {
      return null;
    }
    // Credentials in the URL itself are refused too. They would replace the
    // header the caller built with one the server chose, so the token meant
    // for this host silently stops being sent for that page — and no next
    // link a forge legitimately produces carries them.
    if (url.userInfo.isNotEmpty) return null;
    return url;
  }
  return null;
}
