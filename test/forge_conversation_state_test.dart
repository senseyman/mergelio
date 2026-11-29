import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/issue_view.dart';
import 'package:mergelio/state/review.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

const _conversation = Conversation(
  entries: [
    ConversationEntry.comment(
      ForgeComment(
        id: '1',
        author: ForgeUser(login: 'ann'),
        body: 'Hi',
      ),
    ),
  ],
);

const PullRequestKey _prKey = (repoPath: '/repo', number: 7, head: 'abc');
const IssueTarget _issue = (repoPath: '/repo', number: 7);

const _review = ReviewTarget(
  repoPath: '/repo',
  base: 'def',
  head: 'abc',
  pullRequest: ReviewPullRequest(
    kind: ForgeKind.github,
    number: 7,
    targetBranch: 'main',
  ),
);

ProviderContainer _container(FakeForge? forge) {
  final c = ProviderContainer(
    overrides: [forgeProvider.overrideWith((ref, path) async => forge)],
  );
  addTearDown(c.dispose);
  return c;
}

/// Lets a provider that lost its last listener be disposed.
Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  test('sections start with the conversation open', () {
    final c = _container(null);
    expect(
      c.read(reviewPullRequestSectionsProvider(_prKey)).conversation,
      isTrue,
    );
  });

  group('pull request conversation', () {
    test('null forge gives null conversation', () async {
      final c = _container(null);
      c.read(reviewTargetProvider.notifier).state = _review;

      expect(
        await c.read(pullRequestConversationProvider(_prKey).future),
        isNull,
      );
    });

    test('result survives losing its last listener while the review stays '
        'open', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);
      c.read(reviewTargetProvider.notifier).state = _review;

      final sub = c.listen(pullRequestConversationProvider(_prKey), (_, _) {});
      expect(
        await c.read(pullRequestConversationProvider(_prKey).future),
        _conversation,
      );
      sub.close();
      await _settle();

      expect(
        await c.read(pullRequestConversationProvider(_prKey).future),
        _conversation,
      );
      expect(forge.conversationCalls, 1);
    });

    test('closing the review drops the cached conversation', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);
      c.read(reviewTargetProvider.notifier).state = _review;

      final sub = c.listen(pullRequestConversationProvider(_prKey), (_, _) {});
      await c.read(pullRequestConversationProvider(_prKey).future);
      sub.close();
      c.read(reviewTargetProvider.notifier).state = null;
      await _settle();
      c.read(reviewTargetProvider.notifier).state = _review;

      await c.read(pullRequestConversationProvider(_prKey).future);
      expect(forge.conversationCalls, 2);
    });

    test('a new head for the same request drops the cached one', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);
      c.read(reviewTargetProvider.notifier).state = _review;

      await c.read(pullRequestConversationProvider(_prKey).future);
      c.read(reviewTargetProvider.notifier).state = const ReviewTarget(
        repoPath: '/repo',
        base: 'def',
        head: 'fff',
        pullRequest: ReviewPullRequest(
          kind: ForgeKind.github,
          number: 7,
          targetBranch: 'main',
        ),
      );
      await _settle();
      c.read(reviewTargetProvider.notifier).state = _review;

      await c.read(pullRequestConversationProvider(_prKey).future);
      expect(forge.conversationCalls, 2);
    });

    test('a read for a review not on screen is not kept', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);

      await c.read(pullRequestConversationProvider(_prKey).future);
      await _settle();
      await c.read(pullRequestConversationProvider(_prKey).future);

      expect(forge.conversationCalls, 2);
    });

    test('a diff mode switch keeps the cached conversation', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);
      c.read(reviewTargetProvider.notifier).state = _review;

      await c.read(pullRequestConversationProvider(_prKey).future);
      c.read(reviewTargetProvider.notifier).state = _review.withThreeDot(false);
      await _settle();

      await c.read(pullRequestConversationProvider(_prKey).future);
      expect(forge.conversationCalls, 1);
    });
  });

  group('issue conversation', () {
    test('null forge gives null conversation', () async {
      final c = _container(null);
      c.read(issueTargetProvider.notifier).state = _issue;

      expect(await c.read(issueConversationProvider(_issue).future), isNull);
    });

    test('a read for an issue not on screen is not kept', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);

      await c.read(issueConversationProvider(_issue).future);
      await _settle();
      await c.read(issueConversationProvider(_issue).future);

      expect(forge.conversationCalls, 2);
    });

    test('result survives losing its last listener while the issue stays '
        'open', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);
      c.read(issueTargetProvider.notifier).state = _issue;

      final sub = c.listen(issueConversationProvider(_issue), (_, _) {});
      expect(
        await c.read(issueConversationProvider(_issue).future),
        _conversation,
      );
      sub.close();
      await _settle();

      expect(
        await c.read(issueConversationProvider(_issue).future),
        _conversation,
      );
      expect(forge.conversationCalls, 1);
    });

    test('closing the issue drops the cached conversation', () async {
      final forge = FakeForge(host: _host, conversations: {7: _conversation});
      final c = _container(forge);
      c.read(issueTargetProvider.notifier).state = _issue;

      final sub = c.listen(issueConversationProvider(_issue), (_, _) {});
      await c.read(issueConversationProvider(_issue).future);
      sub.close();
      c.read(issueTargetProvider.notifier).state = null;
      await _settle();
      c.read(issueTargetProvider.notifier).state = _issue;

      await c.read(issueConversationProvider(_issue).future);
      expect(forge.conversationCalls, 2);
    });
  });
}
