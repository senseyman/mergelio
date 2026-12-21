// Every translation has to carry exactly the template's keys and the same
// arguments in each message. gen-l10n quietly falls back to English for a
// missing key, and a dropped argument renders a sentence that names nothing,
// so neither shows up anywhere but in front of a user.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/l10n/language_names.dart';

const _shipped = {
  'en',
  'uk',
  'de',
  'fr',
  'es',
  'it',
  'pt',
  'pl',
  'zh',
  'ja',
  'ko',
  'hi',
};

/// The argument names a message refers to — `{name}` and the selector of
/// `{count, plural, …}` / `{kind, select, …}`, including ones nested inside a
/// plural or select case. Case labels and literal text are not arguments.
Set<String> icuArguments(String message) {
  final found = <String>{};
  var i = 0;
  // Declared ahead of [text] because the two recurse into each other.
  late final void Function() argument;

  // Reads message text until an unmatched '}' (or the end), collecting the
  // arguments it meets.
  void text() {
    while (i < message.length && message[i] != '}') {
      if (message[i] == '{') {
        i++;
        argument();
      } else {
        i++;
      }
    }
  }

  void skipSpace() {
    while (i < message.length && message[i].trim().isEmpty) {
      i++;
    }
  }

  String word() {
    final start = i;
    while (i < message.length && !',{}'.contains(message[i])) {
      i++;
    }
    return message.substring(start, i).trim();
  }

  // Positioned just past an argument's opening '{'.
  argument = () {
    final name = word();
    if (name.isNotEmpty) found.add(name);
    if (i < message.length && message[i] == ',') {
      i++;
      final kind = word();
      if (i < message.length &&
          message[i] == ',' &&
          (kind == 'plural' || kind == 'select')) {
        i++;
        // Cases: label{text} label{text} …
        while (i < message.length) {
          skipSpace();
          if (i >= message.length || message[i] == '}') break;
          word(); // the case label, e.g. one, =0, other
          if (i < message.length && message[i] == '{') {
            i++;
            text();
            if (i < message.length) i++; // the case's closing '}'
          } else {
            break;
          }
        }
      } else {
        // A typed argument such as {n, number}: skip to its close.
        while (i < message.length && message[i] != '}') {
          i++;
        }
      }
    }
    if (i < message.length && message[i] == '}') i++;
  };

  text();
  return found;
}

Map<String, dynamic> _arb(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

Map<String, String> _messages(Map<String, dynamic> arb) => {
  for (final e in arb.entries)
    if (!e.key.startsWith('@')) e.key: e.value as String,
};

void main() {
  test('argument reader sees selectors and nested arguments only', () {
    expect(icuArguments('Fetch {remote} now'), {'remote'});
    expect(
      icuArguments(
        '{count, plural, one{# commit on {branch}} other{# commits}}',
      ),
      {'count', 'branch'},
    );
    expect(icuArguments('{kind, select, a{A} other{B}}'), {'kind'});
    expect(icuArguments('No arguments'), isEmpty);
  });

  test('the app ships exactly the agreed languages', () {
    final codes = AppLocalizations.supportedLocales
        .map((l) => l.languageCode)
        .toSet();
    expect(codes, _shipped);
  });

  final arbFiles =
      Directory('lib/l10n')
          .listSync()
          .whereType<File>()
          .where((f) => RegExp(r'app_\w+\.arb$').hasMatch(f.path))
          .map((f) => f.path)
          .toList()
        ..sort();

  test('every shipped language has an ARB file', () {
    final codes = arbFiles
        .map((p) => RegExp(r'app_(\w+)\.arb$').firstMatch(p)!.group(1))
        .toSet();
    expect(codes, _shipped);
  });

  final template = _messages(_arb('lib/l10n/app_en.arb'));

  for (final path in arbFiles) {
    final code = RegExp(r'app_(\w+)\.arb$').firstMatch(path)!.group(1)!;
    if (code == 'en') continue;

    group('$code ARB', () {
      final arb = _arb(path);
      final messages = _messages(arb);

      test('declares its own locale', () {
        expect(arb['@@locale'], code);
      });

      test('has exactly the template keys', () {
        final missing = template.keys.toSet().difference(messages.keys.toSet());
        final extra = messages.keys.toSet().difference(template.keys.toSet());
        expect(missing, isEmpty, reason: 'keys missing from $path');
        expect(extra, isEmpty, reason: 'keys in $path the template lacks');
      });

      test('keeps every message\'s arguments', () {
        final wrong = <String>[];
        for (final key in template.keys) {
          final translated = messages[key];
          if (translated == null) continue;
          final want = icuArguments(template[key]!);
          final got = icuArguments(translated);
          if (!_sameSet(want, got)) wrong.add('$key: want $want, got $got');
        }
        expect(wrong, isEmpty);
      });

      test('no message is left empty', () {
        final empty = [
          for (final e in messages.entries)
            if (e.value.trim().isEmpty && template[e.key]!.trim().isNotEmpty)
              e.key,
        ];
        expect(empty, isEmpty);
      });
    });
  }

  test('every shipped language has a name in its own script', () {
    for (final l in AppLocalizations.supportedLocales) {
      expect(
        languageEndonym(l.languageCode),
        isNot(l.languageCode),
        reason: 'no display name for ${l.languageCode}',
      );
    }
  });
}

bool _sameSet(Set<String> a, Set<String> b) =>
    a.length == b.length && a.containsAll(b);
