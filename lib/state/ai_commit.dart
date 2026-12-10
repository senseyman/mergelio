import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../data/ai/ollama_client.dart';
import '../data/net/proxied_client.dart';
import '../domain/ai/commit_prompt.dart';
import '../domain/ai/ollama.dart';
import '../domain/git/git_service.dart';
import 'network.dart';
import 'ollama.dart';
import 'settings_controller.dart';

/// Whether commit messages can be written by the local model: AI switched on,
/// a model chosen, and an address that can be used.
final aiCommitReadyProvider = Provider<bool>((ref) {
  final (on, url, model) = ref.watch(
    settingsProvider.select(
      (s) => (s.ollamaEnabled, s.ollamaUrl, s.ollamaModel),
    ),
  );
  return on && model.isNotEmpty && ollamaBaseUri(url) != null;
});

/// The generator for the configured model, or null when AI is not ready.
final aiCommitGeneratorProvider = Provider<AiCommitGenerator?>((ref) {
  if (!ref.watch(aiCommitReadyProvider)) return null;
  final (url, model) = ref.watch(
    settingsProvider.select((s) => (s.ollamaUrl, s.ollamaModel)),
  );
  final base = ollamaBaseUri(url)!;
  final injected = ref.watch(ollamaHttpClientProvider);
  return AiCommitGenerator(
    base: base,
    model: model,
    newClient: () async {
      if (injected != null) return (injected, false);
      if (!ollamaUsesProxy(base)) return (http.Client(), true);
      return (
        proxiedHttpClient(await ref.read(proxyPolicyProvider.future)),
        true,
      );
    },
  );
});

/// Writes commit messages with one model on one server.
class AiCommitGenerator {
  final Uri base;
  final String model;

  /// A client for one generation, and whether it is this generator's to
  /// close.
  final Future<(http.Client, bool)> Function() newClient;

  const AiCommitGenerator({
    required this.base,
    required this.model,
    required this.newClient,
  });

  /// The host the changes are sent to when it is not this machine; null when
  /// they stay here.
  String? get remoteHost => ollamaUsesProxy(base) ? base.host : null;

  /// The model's answer as it arrives. Cancelling the subscription stops it.
  Stream<String> generate(CommitPromptInput input) =>
      chat(commitMessagePrompt(input));

  /// The model's answer to [messages] as it arrives. Cancelling the
  /// subscription stops it.
  Stream<String> chat(List<OllamaChatMessage> messages) async* {
    final (inner, owned) = await newClient();
    final client = OllamaClient(inner);
    try {
      yield* client.chat(base, model, messages);
    } finally {
      if (owned) client.close();
    }
  }
}

const _diffArgs = ['--no-color', '--no-ext-diff', '-M'];

/// What the composer's message is written from, worked out from the
/// repository's state: a merge or squash merge in progress, an amend, or a
/// plain commit of what is staged.
Future<CommitPromptInput> composerAiInput(
  GitService git,
  String path, {
  bool amend = false,
  bool conventional = false,
}) async {
  Future<String> out(List<String> args, {String? stdin}) async =>
      (await git.run(args, repoPath: path, stdin: stdin)).out;
  Future<String> staged([String? against]) =>
      out(['diff', '--cached', ..._diffArgs, ?against]);

  final mergeHead = await git.run([
    'rev-parse',
    '-q',
    '--verify',
    'MERGE_HEAD',
  ], repoPath: path);
  if (mergeHead.ok && mergeHead.out.trim().isNotEmpty) {
    final incoming = await out([
      'log',
      '--format=- %s',
      '--max-count=50',
      'HEAD..MERGE_HEAD',
    ]);
    return CommitPromptInput(
      kind: CommitContextKind.merge,
      diff: await staged(),
      notes: incoming,
      conventional: conventional,
    );
  }
  final squashMsg = await _gitFile(git, path, 'SQUASH_MSG');
  if (squashMsg != null) {
    return CommitPromptInput(
      kind: CommitContextKind.squashMerge,
      diff: await staged(),
      notes: _withoutComments(squashMsg),
      conventional: conventional,
    );
  }
  if (amend) {
    final parent = await git.run([
      'rev-parse',
      '-q',
      '--verify',
      'HEAD^',
    ], repoPath: path);
    // The first commit has no parent: compare with the empty tree, whose id
    // depends on the repository's hash.
    final against = parent.ok && parent.out.trim().isNotEmpty
        ? parent.out.trim()
        : await out(['hash-object', '-t', 'tree', '--stdin'], stdin: '');
    return CommitPromptInput(
      kind: CommitContextKind.amend,
      diff: await staged(against),
      notes: await out(['log', '-1', '--format=%B', 'HEAD']),
      conventional: conventional,
    );
  }
  return CommitPromptInput(
    kind: CommitContextKind.commit,
    diff: await staged(),
    conventional: conventional,
  );
}

/// What a new message for the existing commit [sha] is written from: its
/// current message and its own changes.
Future<CommitPromptInput> commitAiInput(
  GitService git,
  String path,
  String sha,
  CommitContextKind kind, {
  bool conventional = false,
}) async {
  Future<String> out(List<String> args) async =>
      (await git.run(args, repoPath: path)).out;
  return CommitPromptInput(
    kind: kind,
    notes: (await out(['log', '-1', '--format=%B', sha])).trim(),
    // A merge commit is shown as what it brought into the first parent:
    // the plain diff its message describes, not git's combined one.
    diff: await out([
      'show',
      '--format=',
      '--diff-merges=first-parent',
      ..._diffArgs,
      sha,
    ]),
    conventional: conventional,
  );
}

Future<String?> _gitFile(GitService git, String path, String name) async {
  final p = (await git.run([
    'rev-parse',
    '--git-path',
    name,
  ], repoPath: path)).out.trim();
  if (p.isEmpty) return null;
  final f = File(p.startsWith('/') ? p : '$path/$p');
  return f.existsSync() ? f.readAsString() : null;
}

String _withoutComments(String message) =>
    message.split('\n').where((l) => !l.startsWith('#')).join('\n').trim();
