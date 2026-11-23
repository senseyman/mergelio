import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/data/update/installer_factory.dart';
import 'package:mergelio/data/update/installer_linux.dart';
import 'package:mergelio/data/update/installer_macos.dart';
import 'package:mergelio/data/update/installer_windows.dart';
import 'package:mergelio/data/update/update_installer.dart';

class FakeLauncher implements ProcessLauncher {
  final List<List<String>> ran = [];
  final List<List<String>> detached = [];
  final Map<String, ProcessResult> results;

  FakeLauncher([this.results = const {}]);

  @override
  Future<ProcessResult> run(String executable, List<String> arguments) async {
    ran.add([executable, ...arguments]);
    return results[executable] ?? ProcessResult(0, 0, '', '');
  }

  @override
  Future<void> startDetached(String executable, List<String> arguments) async {
    detached.add([executable, ...arguments]);
  }
}

void main() {
  group('the process seam', () {
    test('records a command instead of running it', () async {
      final launcher = FakeLauncher();
      await launcher.run('codesign', const ['-v', 'Mergelio.app']);
      expect(launcher.ran.single, ['codesign', '-v', 'Mergelio.app']);
      expect(launcher.detached, isEmpty);
    });

    test('keeps a detached launch apart from a plain run', () async {
      final launcher = FakeLauncher();
      await launcher.startDetached('/bin/sh', const ['swap.sh', '123']);
      expect(launcher.detached.single, ['/bin/sh', 'swap.sh', '123']);
      expect(launcher.ran, isEmpty);
    });

    test('hands back the exit code a test asked it to', () async {
      final launcher = FakeLauncher({
        'codesign': ProcessResult(0, 1, '', 'not signed'),
      });
      final result = await launcher.run('codesign', const []);
      expect(result.exitCode, 1);
      expect(result.stderr, 'not signed');
    });
  });

  group('windows', () {
    const exe = r'C:\Program Files\Mergelio\Mergelio.exe';

    File msiFile(String name) {
      final dir = Directory.systemTemp.createTempSync('mergelio-msi-test');
      addTearDown(() => dir.deleteSync(recursive: true));
      return File('${dir.path}/$name')..writeAsStringSync('');
    }

    WindowsInstaller installer(FakeLauncher launcher) => WindowsInstaller(
      launcher: launcher,
      processId: 4242,
      executablePath: exe,
    );

    test('hands the MSI to a detached PowerShell helper', () async {
      final launcher = FakeLauncher();
      final msi = msiFile('Mergelio-1.17.0-windows-x64.msi');

      await installer(launcher).handOff(msi);

      expect(launcher.ran, isEmpty);
      final cmd = launcher.detached.single;
      expect(cmd.first, 'powershell.exe');
      expect(cmd, containsAll(['-NoProfile', '-NonInteractive', '-Command']));
      expect(cmd.last, contains(msi.path));
    });

    test('refuses a file that is not there', () async {
      final launcher = FakeLauncher();
      await expectLater(
        installer(launcher).handOff(File('/nope/Mergelio.msi')),
        throwsA(isA<UpdateInstallError>()),
      );
      expect(launcher.detached, isEmpty);
    });

    // A setup.exe left over from an older manifest must never reach msiexec.
    test('refuses anything but an .msi', () async {
      final launcher = FakeLauncher();
      await expectLater(
        installer(launcher).handOff(msiFile('Mergelio-1.16.1-setup.exe')),
        throwsA(isA<UpdateInstallError>()),
      );
      expect(launcher.detached, isEmpty);
    });
  });

  group('msi upgrade script', () {
    const exe = r'C:\Program Files\Mergelio\Mergelio.exe';
    const msi = r'C:\Users\dev\AppData\Local\Temp\Mergelio-1.17.0.msi';

    String script({String exePath = exe, String msiPath = msi}) =>
        msiUpgradeScript(processId: 4242, msiPath: msiPath, exePath: exePath);

    // msiexec cannot replace Mergelio.exe while it runs, and the app only
    // exits after the hand-off returns.
    test('waits for the app, installs, then relaunches - in that order', () {
      final s = script();
      final wait = s.indexOf('Wait-Process -Id 4242');
      final install = s.indexOf('msiexec.exe');
      final relaunch = s.indexOf("Start-Process -FilePath '$exe'");
      expect(wait, isNonNegative);
      expect(install, greaterThan(wait));
      expect(relaunch, greaterThan(install));
    });

    test('waits for msiexec to finish before relaunching', () {
      final msiexecLine = script()
          .split('\n')
          .firstWhere((l) => l.contains('msiexec.exe'));
      expect(msiexecLine, contains('-Wait'));
    });

    test('installs quietly with a progress bar and no reboot', () {
      final s = script();
      expect(s, contains("'/i'"));
      expect(s, contains("'\"$msi\"'"));
      expect(s, contains("'/passive'"));
      expect(s, contains("'/norestart'"));
    });

    // A major upgrade does not remember a custom install folder on its own.
    test('keeps the folder the app runs from', () {
      expect(
        script(),
        contains(r"""'INSTALLFOLDER="C:\Program Files\Mergelio"'"""),
      );
    });

    test('keeps a path with a quote inside one PowerShell string', () {
      final s = script(exePath: r"C:\Users\O'Neil\Mergelio\Mergelio.exe");
      expect(
        s,
        contains(
          r"Start-Process -FilePath 'C:\Users\O''Neil\Mergelio\Mergelio.exe'",
        ),
      );
      expect(s, contains(r"""'INSTALLFOLDER="C:\Users\O''Neil\Mergelio"'"""));
    });
  });

  group('macos', () {
    Directory workDir() {
      final work = Directory.systemTemp.createTempSync('mergelio-macos-test');
      addTearDown(() => work.deleteSync(recursive: true));
      Directory('${work.path}/extracted/mergelio.app')
          .createSync(recursive: true);
      return work;
    }

    test('verifies the bundle before it swaps anything', () async {
      final work = workDir();
      final zip = File('${work.path}/update.zip')..writeAsStringSync('');

      final launcher = FakeLauncher();
      await MacosInstaller(
        launcher: launcher,
        bundlePath: '/Applications/mergelio.app',
        processId: 4242,
        workDir: work,
      ).handOff(zip);

      expect(launcher.ran[0].first, 'ditto');
      expect(launcher.ran[1].first, 'codesign');
      expect(launcher.ran[2].first, 'spctl');
      expect(launcher.detached.single.first, '/bin/bash');
      expect(launcher.detached.single, contains('4242'));
      expect(launcher.detached.single, contains('/Applications/mergelio.app'));
    });

    test('stops when the signature does not check out', () async {
      final work = workDir();
      final zip = File('${work.path}/update.zip')..writeAsStringSync('');

      final launcher = FakeLauncher({
        'codesign': ProcessResult(0, 1, '', 'code object is not signed at all'),
      });

      await expectLater(
        MacosInstaller(
          launcher: launcher,
          bundlePath: '/Applications/mergelio.app',
          processId: 4242,
          workDir: work,
        ).handOff(zip),
        throwsA(isA<UpdateInstallError>()),
      );
      expect(launcher.detached, isEmpty);
    });

    test('stops when Gatekeeper rejects the bundle', () async {
      final work = workDir();
      final zip = File('${work.path}/update.zip')..writeAsStringSync('');

      final launcher = FakeLauncher({
        'spctl': ProcessResult(0, 3, '', 'rejected'),
      });

      await expectLater(
        MacosInstaller(
          launcher: launcher,
          bundlePath: '/Applications/mergelio.app',
          processId: 4242,
          workDir: work,
        ).handOff(zip),
        throwsA(isA<UpdateInstallError>()),
      );
      expect(launcher.detached, isEmpty);
    });
  });

  group('linux', () {
    test('never installs in place', () async {
      const installer = LinuxInstaller();
      expect(installer.canInstallInPlace, isFalse);
      await expectLater(
        installer.handOff(File('/tmp/whatever.deb')),
        throwsA(isA<UpdateInstallError>()),
      );
    });
  });

  test('the factory picks the installer this host can actually use', () {
    final installer = installerForHost(launcher: FakeLauncher());
    if (Platform.isMacOS) {
      expect(installer, isA<MacosInstaller>());
    } else if (Platform.isWindows) {
      expect(installer, isA<WindowsInstaller>());
    } else {
      expect(installer, isA<LinuxInstaller>());
    }
  });
}
