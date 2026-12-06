import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/ui/workspace/repo_sidebar.dart';

void main() {
  group('remoteMatchesHead', () {
    const rb = RemoteBranch(remote: 'origin', branch: 'main', tip: 'aaa');

    test('true when the current branch tracks it at the same commit', () {
      expect(
        remoteMatchesHead(rb, const [
          Branch(
            name: 'main',
            current: true,
            tip: 'aaa',
            upstream: 'origin/main',
          ),
        ]),
        isTrue,
      );
    });

    test('false when the tips differ', () {
      expect(
        remoteMatchesHead(rb, const [
          Branch(
            name: 'main',
            current: true,
            tip: 'bbb',
            upstream: 'origin/main',
          ),
        ]),
        isFalse,
      );
    });

    test('false when the matching local branch is not checked out', () {
      expect(
        remoteMatchesHead(rb, const [
          Branch(name: 'main', tip: 'aaa', upstream: 'origin/main'),
          Branch(name: 'dev', current: true, tip: 'ccc'),
        ]),
        isFalse,
      );
    });

    test('follows the upstream rather than the branch name', () {
      const other = RemoteBranch(remote: 'fork', branch: 'main', tip: 'aaa');
      const branches = [
        Branch(
          name: 'main',
          current: true,
          tip: 'aaa',
          upstream: 'origin/main',
        ),
      ];
      expect(remoteMatchesHead(other, branches), isFalse);
      expect(
        remoteMatchesHead(
          const RemoteBranch(remote: 'origin', branch: 'trunk', tip: 'aaa'),
          const [
            Branch(
              name: 'work',
              current: true,
              tip: 'aaa',
              upstream: 'origin/trunk',
            ),
          ],
        ),
        isTrue,
      );
    });

    test('falls back to the same name when there is no upstream', () {
      expect(
        remoteMatchesHead(rb, const [
          Branch(name: 'main', current: true, tip: 'aaa'),
        ]),
        isTrue,
      );
    });

    test('false for empty tips', () {
      expect(
        remoteMatchesHead(
          const RemoteBranch(remote: 'origin', branch: 'main'),
          const [Branch(name: 'main', current: true, upstream: 'origin/main')],
        ),
        isFalse,
      );
    });

    test('false when nothing is checked out', () {
      expect(
        remoteMatchesHead(rb, const [Branch(name: 'main', tip: 'aaa')]),
        isFalse,
      );
    });
  });
}
