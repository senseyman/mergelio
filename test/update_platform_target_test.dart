import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/update/platform_target.dart';

void main() {
  test('maps the shipped desktop targets', () {
    expect(platformKey(os: 'macos', arch: 'arm64'), 'macos-arm64');
    expect(platformKey(os: 'windows', arch: 'x64'), 'windows-x64-msi');
    expect(platformKey(os: 'windows', arch: 'arm64'), 'windows-arm64-msi');
  });

  // Builds up to 1.16.1 were installed by Inno Setup and look up the bare
  // windows-<arch> key. That key must stay theirs: the MSI cannot be run with
  // the setup.exe command line they would hand it.
  test('never claims the key the Inno Setup builds look up', () {
    expect(platformKey(os: 'windows', arch: 'x64'), isNot('windows-x64'));
    expect(platformKey(os: 'windows', arch: 'arm64'), isNot('windows-arm64'));
  });

  test('picks the Linux package format from os-release', () {
    const fedora = 'ID=fedora\nID_LIKE=rhel fedora\n';
    const ubuntu = 'ID=ubuntu\nID_LIKE=debian\n';
    expect(
      platformKey(os: 'linux', arch: 'x64', osRelease: fedora),
      'linux-x64-rpm',
    );
    expect(
      platformKey(os: 'linux', arch: 'x64', osRelease: ubuntu),
      'linux-x64-deb',
    );
  });

  test('keeps the package format apart per architecture on Linux', () {
    const fedora = 'ID=fedora\nID_LIKE=rhel fedora\n';
    const ubuntu = 'ID=ubuntu\nID_LIKE=debian\n';
    expect(
      platformKey(os: 'linux', arch: 'arm64', osRelease: fedora),
      'linux-arm64-rpm',
    );
    expect(
      platformKey(os: 'linux', arch: 'arm64', osRelease: ubuntu),
      'linux-arm64-deb',
    );
  });

  test('falls back to deb when os-release says nothing useful', () {
    expect(platformKey(os: 'linux', arch: 'x64'), 'linux-x64-deb');
    expect(platformKey(os: 'linux', arch: 'arm64'), 'linux-arm64-deb');
  });

  test('returns null for a target that has no build', () {
    expect(platformKey(os: 'macos', arch: 'x64'), isNull);
    expect(platformKey(os: 'windows', arch: 'ia32'), isNull);
    expect(platformKey(os: 'linux', arch: 'riscv64'), isNull);
    expect(platformKey(os: 'linux', arch: ''), isNull);
    expect(platformKey(os: 'fuchsia', arch: 'x64'), isNull);
  });
}
