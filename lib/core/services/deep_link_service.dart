import 'dart:async';
import 'dart:io'
    if (dart.library.html) 'package:microvibe/core/stubs/io_stub.dart';
import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/deep_link_utils.dart';
import 'package:microvibe/core/utils/logger_utils.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/core/utils/toast_utils.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:window_manager/window_manager.dart'
    if (dart.library.html) 'package:microvibe/core/stubs/window_manager_stub.dart';

@lazySingleton
class DeepLinkService {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _subscription;
  ServerSocket? _server;

  /// Initializes deep link listening and the single instance server
  void initialize() {
    if (kIsWeb) return; // Web 端不使用 DeepLinkService
    if (_subscription != null) return;

    LoggerUtils.i('Initializing DeepLinkService...');

    // 0. Register protocol (Windows)
    DeepLinkUtils.registerWindowsProtocol();

    // 1. Listen for incoming links via app_links (Web/Mobile/Desktop)
    _subscription = _appLinks.uriLinkStream.listen(
      (uri) {
        LoggerUtils.i('Received Deep Link: $uri');
        _handleDeepLink(uri);
      },
      onError: (err) {
        LoggerUtils.e('Deep Link Stream Error: $err');
      },
    );

    // 2. Start Single Instance Server for Windows
    if (PlatformUtils.isWindows) {
      _startSingleInstanceServer();
    }

    // 3. Check for the link that launched the app (Web/Mobile/Desktop)
    Future.delayed(const Duration(milliseconds: 500), () {
      _checkInitialLink();
    });
  }

  /// Handles a raw link string (e.g. from the single instance server)
  void handleRawLink(String link) {
    try {
      final uri = Uri.parse(link);
      _handleDeepLink(uri);
    } catch (e) {
      LoggerUtils.e('Failed to parse raw link: $link - $e');
    }
  }

  Future<void> _checkInitialLink() async {
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        LoggerUtils.i('Original Initial Link: $initialUri');
        _handleDeepLink(initialUri);
      }
    } catch (e) {
      LoggerUtils.e('Failed to get initial link: $e');
    }
  }

  void _handleDeepLink(Uri uri) {
    String? token;
    String? userId;

    if (uri.scheme == 'microvibe' && uri.host == 'auth') {
      token = uri.queryParameters['token'];
      userId = uri.queryParameters['user_id'];
    } else if (kIsWeb) {
      // 在 Web 端，如果不是专门的 /auth/callback 页面，则尝试解析根路径的参数
      if (uri.path != '/auth/callback' && uri.path != '/#/auth/callback') {
        token = uri.queryParameters['token'];
        userId = uri.queryParameters['user_id'];
      }
    }

    if (token != null) {
      LoggerUtils.i('Dispatching OAuth token to AuthBloc');

      // Show success toast
      ToastUtils.success('登录成功');

      getIt<AuthBloc>().add(
        AuthEvent.oauthDeepLinkReceived(token: token, userId: userId),
      );
    }
  }

  Future<void> _startSingleInstanceServer() async {
    const int port = 49152;
    try {
      _server = await ServerSocket.bind('127.0.0.1', port);
      _server!.listen((socket) {
        socket.listen((data) {
          final message = String.fromCharCodes(data);
          if (message.startsWith('microvibe://')) {
            LoggerUtils.i('Forwarded link received: $message');
            handleRawLink(message);
            // Bring window to front
            windowManager.show();
            windowManager.focus();
          }
        });
      });
      LoggerUtils.i('Single instance server listening on port $port');
    } catch (e) {
      LoggerUtils.e('Could not start single instance server: $e');
    }
  }

  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _server?.close();
    _server = null;
  }
}
