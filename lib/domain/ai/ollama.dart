import 'dart:convert';
import 'dart:io';

/// Where Ollama listens when it is installed with its defaults.
const kDefaultOllamaUrl = 'http://localhost:11434';

/// The server address typed in Preferences as a base url, or null when it
/// cannot be one. Empty means the default local install. A trailing slash is
/// dropped so endpoints are joined with exactly one.
Uri? ollamaBaseUri(String typed) {
  final text = typed.trim().isEmpty ? kDefaultOllamaUrl : typed.trim();
  final uri = Uri.tryParse(text);
  if (uri == null) return null;
  if (uri.scheme != 'http' && uri.scheme != 'https') return null;
  if (uri.host.isEmpty) return null;
  // Ollama has no login of its own, and settings are stored in plain text
  // and shown in the address field, so a password has nowhere safe to live.
  if (uri.userInfo.isNotEmpty) return null;
  var path = uri.path;
  while (path.endsWith('/')) {
    path = path.substring(0, path.length - 1);
  }
  // Built afresh: Uri.replace treats a null query or fragment as "keep".
  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    port: uri.hasPort ? uri.port : null,
    path: path,
  );
}

/// `<base>/api/<name>`, keeping any path the base already has (Ollama behind
/// a reverse proxy under a sub-path).
Uri ollamaEndpoint(Uri base, String name) =>
    base.replace(path: '${base.path}/api/$name');

/// Whether [host] names this machine. Such requests never go through a
/// proxy: a proxy cannot reach the user's own loopback interface.
bool isLoopbackHost(String host) {
  final h = host.toLowerCase();
  if (h == 'localhost') return true;
  final ip = InternetAddress.tryParse(h);
  return ip != null && ip.isLoopback;
}

/// A model already downloaded into the Ollama install.
class OllamaModel {
  final String name;
  final int sizeBytes;

  /// Ollama's own label such as "7.6B"; null when it does not say.
  final String? parameterSize;

  const OllamaModel({
    required this.name,
    this.sizeBytes = 0,
    this.parameterSize,
  });
}

/// The `version` from a `/api/version` reply, or null when the reply is not
/// one — which is how something else listening on the port shows up.
String? parseOllamaVersion(String body) {
  final json = _decode(body);
  if (json is! Map) return null;
  final v = json['version'];
  return v is String ? v : null;
}

/// The models in a `/api/tags` reply, sorted by name; null when the reply is
/// not one.
List<OllamaModel>? parseOllamaTags(String body) {
  final json = _decode(body);
  if (json is! Map) return null;
  final list = json['models'];
  if (list is! List) return null;
  final models = <OllamaModel>[];
  for (final e in list) {
    if (e is! Map) continue;
    final name = e['name'];
    if (name is! String || name.isEmpty) continue;
    final size = e['size'];
    final details = e['details'];
    final params = details is Map ? details['parameter_size'] : null;
    models.add(
      OllamaModel(
        name: name,
        sizeBytes: size is int ? size : 0,
        parameterSize: params is String && params.isNotEmpty ? params : null,
      ),
    );
  }
  models.sort((a, b) => a.name.compareTo(b.name));
  return models;
}

Object? _decode(String body) {
  try {
    return jsonDecode(body);
  } on FormatException {
    return null;
  }
}

/// What Preferences shows about the connection.
sealed class OllamaStatus {
  const OllamaStatus();
}

/// Switched off; nothing is contacted.
class OllamaOff extends OllamaStatus {
  const OllamaOff();
}

/// The typed address cannot be used as a url.
class OllamaBadAddress extends OllamaStatus {
  const OllamaBadAddress();
}

class OllamaConnected extends OllamaStatus {
  final String version;
  const OllamaConnected(this.version);
}

/// Nothing answered: not running, wrong port, or it timed out.
class OllamaUnreachable extends OllamaStatus {
  const OllamaUnreachable();
}

/// Something answered with an error code, such as a proxy in front of
/// Ollama asking for a login. Worth showing as is: it may still be Ollama.
class OllamaHttpError extends OllamaStatus {
  final int statusCode;
  const OllamaHttpError(this.statusCode);
}

/// Something answered, but not the way Ollama does.
class OllamaNotOllama extends OllamaStatus {
  const OllamaNotOllama();
}

/// One turn of a conversation sent to `/api/chat`.
class OllamaChatMessage {
  /// 'system', 'user' or 'assistant'.
  final String role;
  final String content;
  const OllamaChatMessage(this.role, this.content);

  Map<String, String> toJson() => {'role': role, 'content': content};
}

/// One line of a streamed `/api/chat` reply.
class OllamaChatChunk {
  final String content;
  final bool done;

  /// What the server said went wrong, when the line is an error.
  final String? error;
  const OllamaChatChunk({this.content = '', this.done = false, this.error});
}

/// A streamed reply line, or null when it is not one.
OllamaChatChunk? parseChatChunk(String line) {
  final json = _decode(line);
  if (json is! Map) return null;
  final error = json['error'];
  if (error is String) return OllamaChatChunk(error: error, done: true);
  final message = json['message'];
  final content = message is Map ? message['content'] : null;
  return OllamaChatChunk(
    content: content is String ? content : '',
    done: json['done'] == true,
  );
}
