import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/release_notes/release_notes.dart';

// Guards the hand-written files: a misnamed or unbundled one is silently never
// shown.
void main() {
  final root = Directory('release_notes');

  List<Directory> versionDirs() =>
      root.listSync().whereType<Directory>().toList();

  test('nothing sits loose in the notes directory', () {
    final loose = root
        .listSync()
        .whereType<File>()
        .map((f) => f.uri.pathSegments.last)
        .where((name) => !name.startsWith('.'));
    expect(loose, isEmpty, reason: 'notes go in release_notes/<version>/');
  });

  test('every notes file is named so the app picks it up', () {
    final files = {
      for (final dir in versionDirs())
        for (final f in dir.listSync(recursive: true))
          if (!f.uri.pathSegments.last.startsWith('.'))
            '$releaseNotesDir${f.path.substring(root.path.length + 1)}'
                .replaceAll(r'\', '/'),
    };
    expect(files, isNotEmpty);

    final picked = {
      for (final e in parseNotesAssets(files).entries)
        for (final lang in e.value) notesAssetFor(e.key, lang, e.value),
    };
    expect(
      files.difference(picked),
      isEmpty,
      reason: 'misnamed, nested, or a language without its English file',
    );
  });

  test('pubspec bundles exactly the version directories', () {
    // Flutter bundles only the files directly inside a listed directory, so
    // each version directory needs its own asset entry.
    final listed = RegExp(r'^    - (release_notes/.*)$', multiLine: true)
        .allMatches(File('pubspec.yaml').readAsStringSync())
        .map((m) => m[1]!)
        .toSet();
    final onDisk = {
      for (final dir in versionDirs())
        '$releaseNotesDir${dir.uri.pathSegments.where((s) => s.isNotEmpty).last}/',
    };
    expect(listed, onDisk);
  });
}
