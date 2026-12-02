import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/review_comments.dart';
import 'package:mergelio/domain/git/diff.dart';
import 'package:mergelio/state/review.dart';
import 'package:mergelio/state/review_comments.dart';

final _refs = ReviewDiffRefs(
  baseSha: 'b' * 40,
  startSha: 'c' * 40,
  headSha: 'a' * 40,
);
final _moved = ReviewDiffRefs(
  baseSha: 'b' * 40,
  startSha: 'c' * 40,
  headSha: 'e' * 40,
);
const _at = DiffAnchor(type: DiffLineType.add, oldPos: 3, newPos: 4);
const _key = (repoPath: '/repo', number: 7);

const _pr = ReviewPullRequest(
  kind: ForgeKind.github,
  number: 7,
  targetBranch: 'main',
);

ReviewSummary _summary({String? mergeBase = 'm'}) => ReviewSummary(
  baseSha: 'c' * 40,
  headSha: 'a' * 40,
  mergeBase: mergeBase == null ? null : 'b' * 40,
  fromRev: mergeBase == null ? null : 'b' * 40,
  counts: (ahead: 1, behind: 0),
  commits: const [],
  commitsTruncated: false,
  files: const [],
);

void main() {
  group('pending review', () {
    late ProviderContainer c;
    PendingReview? read() => c.read(pendingReviewProvider(_key));
    PendingReviewNotifier n() => c.read(pendingReviewProvider(_key).notifier);

    setUp(() => c = ProviderContainer());
    tearDown(() => c.dispose());

    test('starts empty', () => expect(read(), isNull));

    test('the first comment starts a review on that diff', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');

      expect(read()!.diff, _refs);
      expect(read()!.comments.single.body, 'a');
    });

    test('a comment on another diff is refused while some are pending', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');

      expect(
        () => n().add(
          _moved,
          path: 'x',
          oldPath: null,
          start: _at,
          end: _at,
          body: 'b',
        ),
        throwsStateError,
      );
      expect(read()!.comments, hasLength(1));
    });

    test('removing the last comment ends the review', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');
      n().remove(read()!.comments.single.id);

      expect(read(), isNull);
    });

    test('edit changes the text', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');
      n().edit(read()!.comments.single.id, 'b');

      expect(read()!.comments.single.body, 'b');
    });

    test('discard drops everything', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');
      n().discard();

      expect(read(), isNull);
    });

    test('a review the forge says moved stays moved, with its comments', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');
      n().markMoved();

      expect(read()!.moved, isTrue);
      expect(read()!.comments, hasLength(1));
      n().edit(read()!.comments.single.id, 'b');
      expect(read()!.moved, isTrue);
    });

    test('pending reviews of different requests stay apart', () {
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');

      expect(
        c.read(pendingReviewProvider((repoPath: '/repo', number: 8))),
        isNull,
      );
    });

    test('survives having no listener', () async {
      final sub = c.listen(pendingReviewProvider(_key), (_, _) {});
      n().add(_refs, path: 'x', oldPath: null, start: _at, end: _at, body: 'a');
      sub.close();
      await Future<void>.delayed(Duration.zero);

      expect(read(), isNotNull);
    });
  });

  group('the diff a review comments on', () {
    ReviewTarget target({bool threeDot = true, ReviewPullRequest? pr = _pr}) =>
        ReviewTarget(
          repoPath: '/repo',
          base: 'c' * 40,
          head: 'a' * 40,
          threeDot: threeDot,
          pullRequest: pr,
        );

    test('is fork point, target tip and head for a request in three dots', () {
      expect(commentableDiff(target(), _summary()), _refs);
    });

    test('is none in two dots: those lines are not the request diff', () {
      expect(commentableDiff(target(threeDot: false), _summary()), isNull);
    });

    test('is none without a request', () {
      expect(commentableDiff(target(pr: null), _summary()), isNull);
    });

    test('is none without a merge base', () {
      expect(commentableDiff(target(), _summary(mergeBase: null)), isNull);
    });
  });
}
