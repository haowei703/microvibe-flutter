import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/app/router/app_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/core/storage/secure_token_manager.dart';

import 'package:flutter/material.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/features/auth/presentation/widgets/desktop_login_dialog.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  final SecureTokenManager _tokenManager;

  AuthInterceptor(this._tokenManager);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenManager.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Token 失效或未登录：清除本地 Token 并弹出登录窗口(桌面)或跳转登录页(移动)
      _tokenManager.deleteToken().then((_) {
        if (PlatformUtils.isDesktop) {
          final context = AppRouter.navigatorKey.currentContext;
          if (context != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              DesktopLoginDialog.show(context);
            });
          }
        } else {
          AppRouter.goGlobal(RoutePaths.login.path);
        }
      });
    }
    super.onError(err, handler);
  }
}
