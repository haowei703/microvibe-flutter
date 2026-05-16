// Web stub for window_manager
// ignore_for_file: unused_element

final windowManager = _WindowManagerStub();

class _WindowManagerStub {
  Future<void> ensureInitialized() async {}
  Future<void> show() async {}
  Future<void> focus() async {}
  Future<void> waitUntilReadyToShow(
    dynamic options,
    Future<void> Function() callback,
  ) async {}
  Future<bool> isFullScreen() async => false;
  Future<void> setFullScreen(bool isFullScreen) async {}
}

class WindowOptions {
  final dynamic size;
  final dynamic minimumSize;
  final bool center;
  final dynamic backgroundColor;
  final bool skipTaskbar;
  final dynamic titleBarStyle;

  const WindowOptions({
    this.size,
    this.minimumSize,
    this.center = true,
    this.backgroundColor,
    this.skipTaskbar = false,
    this.titleBarStyle,
  });
}

abstract class TitleBarStyle {
  static const normal = 'normal';
}
