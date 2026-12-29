import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/concurrency.dart';

String _whereAmI() => Isolate.current.debugName ?? '';

void main() {
  final here = Isolate.current.debugName ?? '';

  test('work over the threshold runs on another isolate', () async {
    final before = offThreadRuns;
    final where = await offThreadIf(true, _whereAmI);
    expect(where, isNot(here));
    expect(offThreadRuns, before + 1);
  });

  test('work under the threshold runs right here', () async {
    final before = offThreadRuns;
    final where = await offThreadIf(false, _whereAmI);
    expect(where, here);
    expect(offThreadRuns, before);
  });

  testWidgets('work under the threshold resolves inside a widget test', (
    tester,
  ) async {
    // Widget tests run on a fake clock that drives no isolates, so small
    // inputs — the ones test fixtures use — must stay on this one.
    final value = await offThreadIf(false, () => 42);
    expect(value, 42);
  });

  test('an error in the work reaches the caller either way', () async {
    Never boom() => throw StateError('boom');
    await expectLater(offThreadIf(true, boom), throwsStateError);
    await expectLater(offThreadIf(false, boom), throwsStateError);
  });

  test('the size thresholds sit where a copy stops paying', () {
    expect(offThreadLogChars, greaterThan(64 * 1024));
    expect(offThreadDiffChars, greaterThan(64 * 1024));
  });
}
