import 'dart:io';

import 'package:path/path.dart' as p;

import 'update_installer.dart';

/// Hands the downloaded MSI to Windows Installer.
///
/// msiexec cannot replace Mergelio.exe while it runs, and nothing in the MSI
/// brings the app back afterwards, so a small detached PowerShell helper does
/// both: it waits for this process to exit, runs the upgrade, then starts the
/// app again. The helper runs as the logged-in user; msiexec raises the UAC
/// prompt for the per-machine install itself, so the relaunched app is not
/// elevated.
class WindowsInstaller implements UpdateInstaller {
  final ProcessLauncher _launcher;
  final int _processId;
  final String _executablePath;

  /// Authenticode verification of the downloaded MSI. The manifest is already
  /// signed and the download hash-checked; this is a second, platform check.
  final bool verifySignature;

  WindowsInstaller({
    ProcessLauncher? launcher,
    int? processId,
    String? executablePath,
    this.verifySignature = false,
  }) : _launcher = launcher ?? const SystemProcessLauncher(),
       // `pid` is the top-level getter from dart:io: this process's own id.
       _processId = processId ?? pid,
       _executablePath = executablePath ?? Platform.resolvedExecutable;

  @override
  bool get canInstallInPlace => true;

  @override
  Future<void> handOff(File artifact) async {
    if (!artifact.existsSync()) {
      throw UpdateInstallError('installer is missing: ${artifact.path}');
    }
    if (p.extension(artifact.path).toLowerCase() != '.msi') {
      throw UpdateInstallError('not an MSI package: ${artifact.path}');
    }

    if (verifySignature) await _checkAuthenticode(artifact);

    await _launcher.startDetached('powershell.exe', [
      '-NoProfile',
      '-NonInteractive',
      '-Command',
      msiUpgradeScript(
        processId: _processId,
        msiPath: artifact.path,
        exePath: _executablePath,
      ),
    ]);
  }

  Future<void> _checkAuthenticode(File artifact) async {
    final result = await _launcher.run('powershell.exe', [
      '-NoProfile',
      '-Command',
      '(Get-AuthenticodeSignature -LiteralPath ${_quote(artifact.path)}).Status',
    ]);
    if ('${result.stdout}'.trim() != 'Valid') {
      throw UpdateInstallError(
        'installer is not signed by a trusted publisher',
      );
    }
  }
}

/// The PowerShell the update helper runs.
///
/// INSTALLFOLDER is passed explicitly because a major upgrade does not
/// remember a folder the user picked at first install: without it the new
/// version would land in the default location and the relaunch would miss it.
/// The app is started again whatever msiexec returns: when the user declines
/// UAC or the upgrade rolls back, the old version is still there to run.
String msiUpgradeScript({
  required int processId,
  required String msiPath,
  required String exePath,
}) {
  final installDir = p.windows.dirname(exePath);
  return [
    "\$ErrorActionPreference = 'SilentlyContinue'",
    'Wait-Process -Id $processId -Timeout 120',
    'Start-Process -FilePath msiexec.exe -Wait -ArgumentList @('
        "'/i', ${_quote('"$msiPath"')}, '/passive', '/norestart', "
        '${_quote('INSTALLFOLDER="$installDir"')})',
    'Start-Process -FilePath ${_quote(exePath)}',
  ].join('\n');
}

/// A PowerShell single-quoted string: nothing inside is expanded, and a single
/// quote is written twice.
String _quote(String value) => "'${value.replaceAll("'", "''")}'";
