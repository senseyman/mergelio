import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/ai/commit_prompt.dart';
import 'package:mergelio/domain/ai/ollama.dart';

String _file(String path, int lines) {
  final b = StringBuffer()
    ..writeln('diff --git a/$path b/$path')
    ..writeln('--- a/$path')
    ..writeln('+++ b/$path')
    ..writeln('@@ -1,1 +1,$lines @@');
  for (var i = 0; i < lines; i++) {
    b.writeln('+line $i of $path');
  }
  return b.toString();
}

void main() {
  group('capDiff', () {
    test('a small diff is kept whole', () {
      final d = _file('a.txt', 3);
      expect(capDiff(d, maxChars: 10000), d);
    });

    test('keeps whole files that fit and lists the rest with counts', () {
      final d = _file('small.txt', 2) + _file('big.txt', 500);
      final out = capDiff(d, maxChars: 400);
      expect(out, contains('+line 1 of small.txt'));
      expect(out, isNot(contains('+line 1 of big.txt')));
      expect(out, contains('big.txt (+500 -0, omitted)'));
      expect(out.length, lessThan(600));
    });

    test('a single file larger than the budget is cut, not dropped', () {
      final out = capDiff(_file('huge.txt', 1000), maxChars: 300);
      expect(out, contains('diff --git a/huge.txt'));
      expect(out.length, lessThanOrEqualTo(400));
      expect(out, contains('huge.txt (+1000 -0, cut)'));
      // Cut at a line end, never inside a line.
      final kept = out.substring(0, out.indexOf('\nOther changed files'));
      expect(
        kept.trimRight().split('\n').last,
        matches(RegExp(r'^\+line \d+ of huge\.txt$')),
      );
    });
  });

  group('commitMessagePrompt', () {
    test('a system rule and the diff in the user message', () {
      final m = commitMessagePrompt(
        const CommitPromptInput(kind: CommitContextKind.commit, diff: 'D!'),
      );
      expect(m.first.role, 'system');
      expect(m.first.content, contains('72'));
      expect(m.first.content, isNot(contains('Conventional')));
      expect(m.last.role, 'user');
      expect(m.last.content, contains('D!'));
    });

    test('a description is always asked for, and again at the end', () {
      for (final conv in [false, true]) {
        final m = commitMessagePrompt(
          CommitPromptInput(
            kind: CommitContextKind.commit,
            diff: 'x',
            conventional: conv,
          ),
        );
        expect(m.first.content, contains('Always'));
        expect(m.first.content, isNot(contains('If the change needs')));
        // Small models read the end of a long request most closely.
        expect(
          m.last.content.trimRight(),
          endsWith(aiShapeReminder(conventional: conv)),
          reason: 'conventional=$conv',
        );
      }
    });

    test('in conventional mode the very last line asks for the type', () {
      final m = commitMessagePrompt(
        const CommitPromptInput(
          kind: CommitContextKind.commit,
          diff: 'x',
          conventional: true,
        ),
      );
      final last = m.last.content.trimRight().split('\n').last;
      expect(last, contains('type(scope): '));
      expect(last, contains('description'));
      expect(aiShapeReminder(), isNot(contains('type(scope)')));
    });

    test('the rules say what + and - lines mean', () {
      final m = commitMessagePrompt(
        const CommitPromptInput(kind: CommitContextKind.commit, diff: 'x'),
      );
      expect(m.first.content, contains('"+" were added'));
      expect(m.first.content, contains('"-" were removed'));
    });

    test('conventional mode asks for type(scope)', () {
      final m = commitMessagePrompt(
        const CommitPromptInput(
          kind: CommitContextKind.commit,
          diff: 'x',
          conventional: true,
        ),
      );
      expect(m.first.content, contains('Conventional Commits'));
      // Small models drop a rule given only once; the request repeats it
      // with an example.
      expect(m.last.content, contains('feat('));
      expect(m.last.content, contains('must start with'));
    });

    test('each kind says what the notes are', () {
      String user(CommitContextKind k) => commitMessagePrompt(
        CommitPromptInput(kind: k, diff: 'x', notes: 'NOTES'),
      ).last.content;
      expect(user(CommitContextKind.merge), contains('merge'));
      expect(user(CommitContextKind.squashed), contains('squash'));
      expect(user(CommitContextKind.reword), contains('current message'));
      expect(user(CommitContextKind.amend), contains('current message'));
      expect(user(CommitContextKind.squashMerge), contains('squash'));
      for (final k in CommitContextKind.values) {
        if (k == CommitContextKind.commit) continue;
        expect(user(k), contains('NOTES'), reason: k.name);
      }
      expect(user(CommitContextKind.commit), isNot(contains('NOTES')));
    });

    test('an empty diff is said, not sent blank', () {
      final m = commitMessagePrompt(
        const CommitPromptInput(kind: CommitContextKind.commit, diff: '  '),
      );
      expect(m.last.content, contains('(no changes)'));
    });
  });

  group('cleanGeneratedMessage', () {
    test('plain text is trimmed', () {
      expect(cleanGeneratedMessage('  Add x\n\nBody.\n'), 'Add x\n\nBody.');
    });

    test('thinking, fences, quotes and preambles go', () {
      expect(
        cleanGeneratedMessage(
          '<think>hmm</think>\nHere is the commit message:\n```\nAdd x\n\nBody\n```',
        ),
        'Add x\n\nBody',
      );
      expect(cleanGeneratedMessage('"Fix typo"'), 'Fix typo');
      expect(cleanGeneratedMessage('Commit message: Fix typo'), 'Fix typo');
      expect(cleanGeneratedMessage('```text\nFix\n```'), 'Fix');
    });

    test('a body straight under the subject gets its blank line', () {
      expect(
        cleanGeneratedMessage(
          'Add divide\nAdds a divide function.\nChecks zero.',
        ),
        'Add divide\n\nAdds a divide function.\nChecks zero.',
      );
    });

    test('separator lines echoed from the request go', () {
      expect(
        cleanGeneratedMessage('fix: typo\n---\nFixed a typo.\n- Tidied.'),
        'fix: typo\n\nFixed a typo.\n- Tidied.',
      );
      expect(
        cleanGeneratedMessage('--- message ---\nAdd x\n\nBody'),
        'Add x\n\nBody',
      );
    });

    test('Summary and Description labels go, words that merely start so stay', () {
      expect(
        cleanGeneratedMessage(
          'Summary: Add divide\n\nDescription:\n- Adds divide.\n- Checks zero.',
        ),
        'Add divide\n\n- Adds divide.\n- Checks zero.',
      );
      expect(
        cleanGeneratedMessage('**Summary:** Add x\n**Description:** Adds x.'),
        'Add x\n\nAdds x.',
      );
      expect(
        cleanGeneratedMessage(
          'Add summary view\n\nDescription field now wraps.',
        ),
        'Add summary view\n\nDescription field now wraps.',
      );
    });

    test('nothing left is null', () {
      expect(cleanGeneratedMessage(''), isNull);
      expect(cleanGeneratedMessage('<think>only</think>'), isNull);
      expect(cleanGeneratedMessage('```\n```'), isNull);
    });
  });

  group('parseChatChunk', () {
    test('content and done', () {
      final c = parseChatChunk(
        '{"message":{"role":"assistant","content":"Add"},"done":false}',
      )!;
      expect(c.content, 'Add');
      expect(c.done, isFalse);
      expect(parseChatChunk('{"done":true}')!.done, isTrue);
    });

    test('an error line is reported', () {
      expect(
        parseChatChunk('{"error":"model not found"}')!.error,
        'model not found',
      );
    });

    test('garbage is null', () {
      expect(parseChatChunk('nope'), isNull);
      expect(parseChatChunk(''), isNull);
    });
  });
}
