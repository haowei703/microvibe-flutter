import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'mobile_router.dart';
import 'desktop_router.dart';

class AppRouter {
  AppRouter._();

  /// 获取当前平台对应的路由器配置
  static GoRouter get router =>
      (PlatformUtils.isMobile) ? MobileRouter.router : DesktopRouter.router;

  /// 获取当前平台对应的导航 Key
  static GlobalKey<NavigatorState> get navigatorKey => (PlatformUtils.isMobile)
      ? MobileRouter.navigatorKey
      : DesktopRouter.navigatorKey;

  /// 全局导航到指定路径
  static void goGlobal(String path, {Object? extra}) {
    router.go(path, extra: extra);
  }

  /// 全局导航到指定命名路由
  static void goNamedGlobal(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    router.goNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }
}
