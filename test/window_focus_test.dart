import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/state/window_focus.dart';

void main() {
  test('tracker mirrors window focus events', () {
    final seen = <bool>[];
    final t = WindowFocusTracker(seen.add);

    t.onWindowBlur();
    t.onWindowFocus();
    t.onWindowMinimize();
    t.onWindowRestore();

    expect(seen, [false, true, false, true]);
  });

  hiddenTests();
}

void hiddenTests() {
  test('tracker reports the window hidden while minimised', () {
    final hidden = <bool>[];
    final t = WindowFocusTracker((_) {}, onHidden: hidden.add);

    t.onWindowBlur();
    t.onWindowMinimize();
    t.onWindowRestore();

    expect(hidden, [true, false]);
  });

  test('only a lifecycle state with nothing on screen counts as hidden', () {
    expect(hiddenInLifecycle(AppLifecycleState.resumed), isFalse);
    // Inactive is a window in the background, still showing.
    expect(hiddenInLifecycle(AppLifecycleState.inactive), isFalse);
    expect(hiddenInLifecycle(AppLifecycleState.hidden), isTrue);
    expect(hiddenInLifecycle(AppLifecycleState.paused), isTrue);
    expect(hiddenInLifecycle(AppLifecycleState.detached), isTrue);
  });
}
