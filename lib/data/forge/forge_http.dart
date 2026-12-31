import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_host.dart';
import 'forge_credentials.dart';

/// One answer from a forge's HTTP API.
class ForgeHttpResponse {
  final int status;
  final String body;
  final Map<String, String> headers;

  const ForgeHttpResponse({
    required this.status,
    required this.body,
    required this.headers,
  });

  /// The validator a conditional request needs, if the response carried one.
  String? get etag => headers['etag'];

  /// Whether the body is unchanged since the validator was sent.
  bool get notModified => status == 304;
}

/// Transport for a forge's REST API.
///
/// Owns exactly three concerns: the headers a call needs, the timeout, and
/// turning a failing status into a [ForgeError]. It knows nothing about pull
/// requests, pagination, or caching — that is what keeps it testable: a
/// stub client keeps everything above it testable with no client at all.
class ForgeHttp {
  /// Which forge's dialect this transport speaks. Required, with no default:
  /// a default would let a new call site send one forge's headers and token
  /// scheme to the other, and the only reliable reviewer of that is the
  /// compiler.
  final ForgeKind kind;
  final http.Client _client;
  final ForgeToken? _token;
  final Duration _timeout;

  ForgeHttp({
    required this.kind,
    http.Client? client,
    ForgeToken? token,
    Duration timeout = const Duration(seconds: 20),
  }) : _client = client ?? http.Client(),
       // The public parameter is named for callers; the field stays
       // private, so this cannot become an initializing formal.
       // ignore: prefer_initializing_formals
       _token = token,
       // ignore: prefer_initializing_formals
       _timeout = timeout;

  /// The headers every request to [kind] carries, with [token] applied under
  /// whichever scheme that forge accepts.
  ///
  /// GitLab reads a personal access token from `PRIVATE-TOKEN`; GitHub reads
  /// it from an `Authorization: Bearer` header. Sending both would hand the
  /// token to a forge that was never asked for it.
  Map<String, String> _headers(ForgeToken? token) => switch (kind) {
    ForgeKind.github => {
      'Accept': 'application/vnd.github+json',
      'X-GitHub-Api-Version': '2022-11-28',
      if (token != null) 'Authorization': 'Bearer ${token.value}',
    },
    ForgeKind.gitlab => {
      'Accept': 'application/json',
      if (token != null) 'PRIVATE-TOKEN': token.value,
    },
  };

  /// Whether calls carry a token. Writes need one; reads do not.
  bool get hasToken => _token != null;

  Future<ForgeHttpResponse> get(Uri url, {String? ifNoneMatch}) async {
    final response = await _send('GET', url, {
      'If-None-Match': ?ifNoneMatch,
    }, null);
    final status = response.status;
    if (status == 304 || (status >= 200 && status < 300)) return response;
    _refuseRedirect(status);
    throw forgeErrorForStatus(status, response.headers);
  }

  /// Reads [url], following one redirect without the token.
  ///
  /// For an endpoint that hands the body off to storage elsewhere, as
  /// GitHub's job logs do: the API answers with a short-lived signed URL on
  /// another host. That URL needs no credentials, and the token must not
  /// travel to a host this code did not choose, so the second request goes
  /// out bare. Only https is followed, and only once.
  Future<String> getHandingOff(Uri url) async {
    final first = await _send('GET', url, const {}, null);
    final status = first.status;
    if (status >= 200 && status < 300) return first.body;
    if (status < 300 || status >= 400) {
      throw forgeErrorForStatus(status, first.headers);
    }
    final location = first.headers['location'];
    final target = location == null ? null : Uri.tryParse(location);
    if (target == null || !target.isAbsolute || target.scheme != 'https') {
      throw const ForgeMalformed('unusable redirect');
    }
    final second = await _sendBare(target);
    if (second.status >= 200 && second.status < 300) return second.body;
    _refuseRedirect(second.status);
    throw forgeErrorForStatus(second.status, second.headers);
  }

  Future<ForgeHttpResponse> _sendBare(Uri url) async {
    final request = http.Request('GET', url)..followRedirects = false;
    try {
      final streamed = await _client.send(request).timeout(_timeout);
      final response = await http.Response.fromStream(streamed);
      return ForgeHttpResponse(
        status: response.statusCode,
        // Storage serves logs as plain bytes, often with no charset, which
        // the http package would read as Latin-1. Logs are UTF-8.
        body: _utf8Text(response.bodyBytes),
        headers: response.headers,
      );
    } on TimeoutException {
      throw const ForgeOffline('timed out');
    } on Object {
      throw const ForgeOffline('could not reach forge');
    }
  }

  /// Sends [json] to [url] as a write.
  ///
  /// The same rules as [get] — https only, no redirect followed, the same
  /// timeout — plus one of its own: with no token there is nobody to write
  /// as, so nothing goes out. Failures are read the way a write means them:
  /// a 403 that is not a spent limit is a refusal of this token, and a 405,
  /// 406, 409 or 422 is the forge declining the change with its own reason.
  Future<ForgeHttpResponse> post(Uri url, Map<String, Object?> json) =>
      _write('POST', url, json);

  /// [post] with PUT, for the writes a forge models as replacing a state.
  Future<ForgeHttpResponse> put(Uri url, Map<String, Object?> json) =>
      _write('PUT', url, json);

  /// [post] with PATCH, for the writes a forge models as editing a field.
  Future<ForgeHttpResponse> patch(Uri url, Map<String, Object?> json) =>
      _write('PATCH', url, json);

  /// [post] with DELETE and no body, for removing what a write made.
  Future<ForgeHttpResponse> delete(Uri url) => _write('DELETE', url, null);

  Future<ForgeHttpResponse> _write(
    String method,
    Uri url,
    Map<String, Object?>? json,
  ) async {
    if (_token == null) {
      // Checked after the scheme so a bad url is still reported as one.
      _refuseInsecure(url);
      throw const ForgeUnauthenticated();
    }
    final response = await _send(
      method,
      url,
      json == null ? const {} : const {'Content-Type': 'application/json'},
      json == null ? null : jsonEncode(json),
    );
    final status = response.status;
    if (status >= 200 && status < 300) return response;
    _refuseRedirect(status);
    throw forgeWriteErrorForStatus(status, response.headers, response.body);
  }

  void _refuseInsecure(Uri url) {
    if (url.scheme != 'https') {
      // Refuse before this ever reaches the network: a forge is always
      // reached over https, no matter what a caller's URL says.
      throw const ForgeMalformed('refusing non-https url');
    }
  }

  void _refuseRedirect(int status) {
    if (status >= 300 && status < 400) {
      // GitHub answers 301 when a repository has been renamed. Refusing to
      // follow it means that case surfaces as an error here rather than
      // silently sending the token onward — resolving the new location is
      // a job for the layer that knows what a repository is, not this one.
      throw const ForgeMalformed('unexpected redirect');
    }
  }

  Future<ForgeHttpResponse> _send(
    String method,
    Uri url,
    Map<String, String> extraHeaders,
    String? body,
  ) async {
    _refuseInsecure(url);

    final token = _token;
    // A client that follows redirects resends these headers, bearer token
    // included, to wherever the redirect points — a host this call never
    // chose to trust. Building the request by hand and disabling redirects
    // keeps the token from ever going out over a hop this code did not
    // approve; a 3xx response is handled by the caller instead.
    final request = http.Request(method, url)
      ..followRedirects = false
      ..headers.addAll({..._headers(token), ...extraHeaders});
    if (body != null) request.body = body;

    final http.Response response;
    try {
      final streamed = await _client.send(request).timeout(_timeout);
      response = await http.Response.fromStream(streamed);
    } on TimeoutException {
      // The detail is fixed text: it is echoed verbatim by toString(), so
      // nothing derived from the request may appear in it.
      throw const ForgeOffline('timed out');
    } on Object {
      // Deliberately broad: this is a GUI application, and narrowing to
      // `on Exception` would let a stray `StateError` or similar escape a
      // network call as an unhandled crash instead of surfacing as
      // "offline", which is the honest answer either way.
      throw const ForgeOffline('could not reach forge');
    }
    return ForgeHttpResponse(
      status: response.statusCode,
      // Forge APIs answer in UTF-8, but a trace or an error page may name no
      // charset, which the http package would read as Latin-1.
      body: _utf8Text(response.bodyBytes),
      headers: response.headers,
    );
  }

  void close() => _client.close();
}

/// The failure a write's non-success [status] represents. Differs from a
/// read's only where a write means something else by the same status.
ForgeError forgeWriteErrorForStatus(
  int status,
  Map<String, String> headers,
  String body,
) {
  final read = forgeErrorForStatus(status, headers);
  // A read's 403 is "not visible"; a write's is a token or role that may
  // not do this, which is a different thing to tell the person.
  if (status == 403 && read is ForgeNotVisible) return const ForgeForbidden();
  // 406 is GitLab's "this branch cannot be merged".
  if (status == 405 || status == 406 || status == 409 || status == 422) {
    return ForgeRejected(status, forgeRejectionReason(body));
  }
  return read;
}

/// The longest reason kept from a forge's refusal.
const _maxReason = 200;

/// The forge's own one-line explanation in an error [body], or empty when
/// there is none to read.
///
/// GitHub puts specifics in `errors` (strings or objects with `message`) and
/// a generic word in `message`, so the specifics win. GitLab puts it in
/// `message` — a string, a list, or field names mapped to lists — or in
/// `error`.
String forgeRejectionReason(String body) {
  Object? json;
  try {
    json = jsonDecode(body);
  } on FormatException {
    return '';
  }
  if (json is! Map) return '';

  String? first(Object? value) {
    if (value is String) return value;
    if (value is List) {
      for (final v in value) {
        final s = first(v);
        if (s != null) return s;
      }
      return null;
    }
    if (value is Map) {
      final message = value['message'];
      if (message != null) return first(message);
      for (final MapEntry(:key, value: inner) in value.entries) {
        final s = first(inner);
        if (s != null) return '$key $s';
      }
    }
    return null;
  }

  final raw =
      first(json['errors']) ??
      first(json['message']) ??
      first(json['error']) ??
      '';
  final line = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
  return line.length > _maxReason ? line.substring(0, _maxReason) : line;
}

/// [bytes] as UTF-8 text, any malformed sequence replaced rather than
/// failing the read. The decoder already drops a leading byte-order mark.
String _utf8Text(List<int> bytes) => utf8.decode(bytes, allowMalformed: true);
