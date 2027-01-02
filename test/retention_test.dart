// Per-repository state outlives the widgets showing it, so a tab switch paints
// at once. It must not outlive the tab: a long session that opens and closes
// many repositories would otherwise pin every history it ever loaded. And
// answers kept about immutable objects are kept only for the most recent few.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/state/retention.dart';

void main() {
  group('RepoRetention', () {
    late ProviderContainer c;
    late Map<String, int> builds;
    late AutoDisposeFutureProviderFamily<int, String> held;

    setUp(() {
      builds = {};
      c = ProviderContainer();
      held = FutureProvider.autoDispose.family<int, String>((ref, path) async {
        ref.read(repoRetentionProvider).hold(ref, path);
        return builds[path] = (builds[path] ?? 0) + 1;
      });
    });
    tearDown(() => c.dispose());

    Future<void> settle() => Future<void>.delayed(Duration.zero);

    test('keeps a provider alive with nobody listening', () async {
      await c.read(held('/a').future);
      await settle();

      expect(c.exists(held('/a')), isTrue);
    });

    test('releasing the repository lets its providers go', () async {
      await c.read(held('/a').future);
      await c.read(held('/b').future);

      c.read(repoRetentionProvider).release('/a');
      await settle();

      expect(c.exists(held('/a')), isFalse);
      expect(c.exists(held('/b')), isTrue);
    });

    test(
      'a provider rebuilt since it was first held is still let go',
      () async {
        final sub = c.listen(held('/a'), (_, _) {});
        await c.read(held('/a').future);
        c.invalidate(held('/a'));
        await c.read(held('/a').future);
        sub.close();
        expect(builds['/a'], 2);

        c.read(repoRetentionProvider).release('/a');
        await settle();

        expect(c.exists(held('/a')), isFalse);
        expect(c.read(repoRetentionProvider).heldFor('/a'), 0);
      },
    );

    test('once released, a repository is not held again', () async {
      await c.read(held('/a').future);
      c.read(repoRetentionProvider).release('/a');
      await settle();

      await c.read(held('/a').future);
      await settle();

      expect(c.exists(held('/a')), isFalse);
    });

    test('reopened, a released repository is held again', () async {
      await c.read(held('/a').future);
      c.read(repoRetentionProvider)
        ..release('/a')
        ..reopen('/a');
      await settle();

      await c.read(held('/a').future);
      await settle();

      expect(c.exists(held('/a')), isTrue);
    });

    test('a listener still on screen keeps it after release', () async {
      final sub = c.listen(held('/a'), (_, _) {});
      addTearDown(sub.close);
      await c.read(held('/a').future);

      c.read(repoRetentionProvider).release('/a');
      await settle();

      expect(c.exists(held('/a')), isTrue);
    });
  });

  group('RecentKeepAlive', () {
    late ProviderContainer c;
    late AutoDisposeProviderFamily<int, int> kept;

    setUp(() {
      final recent = RecentKeepAlive<int>(2);
      c = ProviderContainer();
      kept = Provider.autoDispose.family<int, int>((ref, key) {
        recent.keep(ref, key);
        return key;
      });
    });
    tearDown(() => c.dispose());

    Future<void> settle() => Future<void>.delayed(Duration.zero);

    test('keeps the most recent entries after their last listener', () async {
      c.read(kept(1));
      c.read(kept(2));
      await settle();

      expect(c.exists(kept(1)), isTrue);
      expect(c.exists(kept(2)), isTrue);
    });

    test('lets the least recently kept entry go past capacity', () async {
      c.read(kept(1));
      c.read(kept(2));
      c.read(kept(3));
      await settle();

      expect(c.exists(kept(1)), isFalse);
      expect(c.exists(kept(2)), isTrue);
      expect(c.exists(kept(3)), isTrue);
    });

    test('a rebuilt entry counts as recent again', () async {
      c.read(kept(1));
      c.read(kept(2));
      c.invalidate(kept(1));
      // Nobody listens, so invalidating lets it go; reading builds it anew.
      await settle();
      c.read(kept(1));
      c.read(kept(3));
      await settle();

      expect(c.exists(kept(2)), isFalse);
      expect(c.exists(kept(1)), isTrue);
      expect(c.exists(kept(3)), isTrue);
    });
  });
}
