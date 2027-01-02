import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';

/// Whether the app window currently has focus. Defaults to true so tests and
/// any platform that never reports a focus event behave as if it does.
final windowFocusedProvider = StateProvider<bool>((_) => true);

/// Whether the app window is off screen: minimised, or the app hidden. Unlike
/// an unfocused window, which may sit beside the editor in full view, nothing
/// the window draws can be seen. Defaults to false for the same reason
/// [windowFocusedProvider] defaults to true.
final windowHiddenProvider = StateProvider<bool>((_) => false);

/// Whether [state] leaves nothing of the app on screen. Inactive is a window
/// that lost focus and is still showing.
bool hiddenInLifecycle(AppLifecycleState state) => switch (state) {
  AppLifecycleState.resumed || AppLifecycleState.inactive => false,
  AppLifecycleState.hidden ||
  AppLifecycleState.paused ||
  AppLifecycleState.detached => true,
};

/// Mirrors the native window's focus state into [windowFocusedProvider].
/// Background polling (auto-fetch) reads it: a hidden or minimised window has
/// nobody watching the graph, so talking to every remote on a timer there buys
/// nothing and spends the host's rate limit.
class WindowFocusTracker with WindowListener {
  final void Function(bool focused) onChanged;

  /// Told when minimising hides the window and restoring shows it again.
  final void Function(bool hidden)? onHidden;

  WindowFocusTracker(this.onChanged, {this.onHidden});

  @override
  void onWindowFocus() => onChanged(true);

  @override
  void onWindowBlur() => onChanged(false);

  @override
  void onWindowMinimize() {
    onChanged(false);
    onHidden?.call(true);
  }

  @override
  void onWindowRestore() {
    onChanged(true);
    onHidden?.call(false);
  }
}

/// Instantiate once (watched by the app shell) to keep the tracker registered
/// for the app's lifetime.
final windowFocusSyncProvider = Provider<WindowFocusTracker>((ref) {
  void setHidden(bool hidden) =>
      ref.read(windowHiddenProvider.notifier).state = hidden;
  final tracker = WindowFocusTracker(
    (focused) => ref.read(windowFocusedProvider.notifier).state = focused,
    onHidden: setHidden,
  );
  windowManager.addListener(tracker);
  // The window manager reports minimising only; the engine also knows when
  // the app as a whole is hidden (macOS Hide, a window fully covered).
  final lifecycle = AppLifecycleListener(
    onStateChange: (state) => setHidden(hiddenInLifecycle(state)),
  );
  ref.onDispose(() {
    windowManager.removeListener(tracker);
    lifecycle.dispose();
  });
  return tracker;
});
