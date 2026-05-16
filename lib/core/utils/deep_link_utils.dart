import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:microvibe/core/utils/logger_utils.dart';

/// Utility class for deep link handling
class DeepLinkUtils {
  /// Registers the [microvibe] protocol in the Windows registry
  /// This is required for deep links to work on Windows Desktop.
  static Future<void> registerWindowsProtocol() async {
    if (kIsWeb || !Platform.isWindows) return;

    try {
      final String exePath = Platform.resolvedExecutable;
      const String protocol = 'microvibe';

      // Register the protocol in the registry HKCU (Current User)
      // This doesn't require administrator privileges

      // 1. Create the protocol key
      await Process.run('reg', [
        'add',
        'HKCU\\Software\\Classes\\$protocol',
        '/ve',
        '/d',
        'URL:$protocol Protocol',
        '/f',
      ]);

      // 2. Add the URL Protocol flag
      await Process.run('reg', [
        'add',
        'HKCU\\Software\\Classes\\$protocol',
        '/v',
        'URL Protocol',
        '/d',
        '',
        '/f',
      ]);

      // 3. Set the icon
      await Process.run('reg', [
        'add',
        'HKCU\\Software\\Classes\\$protocol\\DefaultIcon',
        '/ve',
        '/d',
        '$exePath,0',
        '/f',
      ]);

      // 4. Set the open command
      await Process.run('reg', [
        'add',
        'HKCU\\Software\\Classes\\$protocol\\shell\\open\\command',
        '/ve',
        '/d',
        '"$exePath" "%1"',
        '/f',
      ]);

      LoggerUtils.i('Deep link protocol "$protocol" registered at: $exePath');
    } catch (e) {
      LoggerUtils.e('Failed to register deep link protocol: $e');
    }
  }

  /// Checks if another instance of the app is already running and forwards
  /// the deep link to it if found.
  /// Returns [true] if this is a second instance and should exit.
  static Future<bool> shouldExitSecondInstance(List<String> args) async {
    if (kIsWeb || !Platform.isWindows) return false;

    const int port = 49152;
    try {
      // Try to connect to the port to see if another instance is running
      final socket = await Socket.connect(
        '127.0.0.1',
        port,
        timeout: const Duration(milliseconds: 500),
      );

      // If we connected, there's another instance
      String? deepLink;
      for (final arg in args) {
        if (arg.startsWith('microvibe://')) {
          deepLink = arg;
          break;
        }
      }

      if (deepLink != null) {
        socket.write(deepLink);
        await socket.flush();
      }
      await socket.close();
      return true;
    } catch (_) {
      // Connection failed: No other instance running
      return false;
    }
  }
}
