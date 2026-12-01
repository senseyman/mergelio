import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/forge_actions.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

ProviderContainer _container(FakeForge? forge, {required bool enabled}) {
  final c = ProviderContainer(
    overrides: [
      forgeProvider.overrideWith((ref, p) async => forge),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          AppSettings(forgeWritesEnabled: enabled),
        ),
      ),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  test('switched off, nothing about the token is asked', () async {
    final forge = FakeWritableForge(host: _host);
    final c = _container(forge, enabled: false);

    expect(await c.read(forgeWriteAccessProvider('/repo').future), isNull);
    expect(forge.writeAccessCalls, 0);
  });

  test('switched on, the forge says what the token may do', () async {
    final forge = FakeWritableForge(
      host: _host,
      access: const WriteReadOnly('repo'),
    );
    final c = _container(forge, enabled: true);

    expect(
      await c.read(forgeWriteAccessProvider('/repo').future),
      const WriteReadOnly('repo'),
    );
    expect(forge.writeAccessCalls, 1);
  });

  test('asked once, then kept', () async {
    final forge = FakeWritableForge(host: _host);
    final c = _container(forge, enabled: true);

    await c.read(forgeWriteAccessProvider('/repo').future);
    await c.read(forgeWriteAccessProvider('/repo').future);

    expect(forge.writeAccessCalls, 1);
  });

  test('turning it on later asks then', () async {
    final forge = FakeWritableForge(host: _host);
    final c = _container(forge, enabled: false);
    final sub = c.listen(forgeWriteAccessProvider('/repo'), (_, _) {});
    addTearDown(sub.close);

    await c.read(forgeWriteAccessProvider('/repo').future);
    c.read(settingsProvider.notifier).setForgeWritesEnabled(true);

    expect(
      await c.read(forgeWriteAccessProvider('/repo').future),
      const WriteAllowed(confirmed: true),
    );
    expect(forge.writeAccessCalls, 1);
  });

  test('a repository not on a forge has no access and no actions', () async {
    final c = _container(null, enabled: true);

    expect(await c.read(forgeWriteAccessProvider('/repo').future), isNull);
    expect(await c.read(forgeActionsProvider('/repo').future), isNull);
  });

  test('a forge that only reads has no actions', () async {
    final c = _container(FakeForge(host: _host), enabled: true);

    expect(await c.read(forgeActionsProvider('/repo').future), isNull);
    expect(await c.read(forgeWriteAccessProvider('/repo').future), isNull);
  });

  test('a writable forge is its own actions', () async {
    final forge = FakeWritableForge(host: _host);
    final c = _container(forge, enabled: true);

    expect(await c.read(forgeActionsProvider('/repo').future), same(forge));
  });

  test('a new token asks again what it may do', () async {
    final token = StateProvider<int>((ref) => 0);
    final forges = [
      FakeWritableForge(host: _host, access: const WriteReadOnly('repo')),
      FakeWritableForge(host: _host),
    ];
    final c = ProviderContainer(
      overrides: [
        // The real forge is rebuilt from the token it watches; a changed
        // token stands in for that here.
        forgeProvider.overrideWith((ref, p) async => forges[ref.watch(token)]),
        settingsProvider.overrideWith(
          (ref) => SettingsController(
            InMemorySettingsRepository(),
            const AppSettings(forgeWritesEnabled: true),
          ),
        ),
      ],
    );
    addTearDown(c.dispose);
    final sub = c.listen(forgeWriteAccessProvider('/repo'), (_, _) {});
    addTearDown(sub.close);

    expect(
      await c.read(forgeWriteAccessProvider('/repo').future),
      const WriteReadOnly('repo'),
    );
    c.read(token.notifier).state = 1;

    expect(
      await c.read(forgeWriteAccessProvider('/repo').future),
      const WriteAllowed(confirmed: true),
    );
    expect(forges[1].writeAccessCalls, 1);
  });
}
