import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:microvibe/app/router/app_router.dart';
import 'package:microvibe/core/utils/platform_utils.dart';

/// 响应式尺寸扩展
extension ResponsiveExtension on num {
  /// 自动适配宽度
  double get rW => _isReallyDesktop ? toDouble() : w;

  /// 自动适配高度
  double get rH => _isReallyDesktop ? toDouble() : h;

  /// 自动适配字体大小
  /// 针对桌面端进行额外的比例校准 (0.9x)，确保在高 DPI 下文字也不会突兀。
  double get rSp => _isReallyDesktop ? toDouble() : sp;

  /// 自动适配圆角/半径
  double get rR => _isReallyDesktop ? toDouble() : r;

  /// 判断是否处于事实上的桌面端/大屏环境
  bool get _isReallyDesktop {
    if (kIsWeb) return true;
    if (PlatformUtils.isDesktop) return true;

    // 如果 Platform 检测失效，尝试通过 Context 获取屏幕宽度作为备选
    try {
      final context = AppRouter.navigatorKey.currentContext;
      if (context != null) {
        return ResponsiveBreakpoints.of(context).largerThan(MOBILE);
      }
    } catch (_) {}

    return false;
  }
}

/// 辅助构造器
class ResponsiveBuilder {
  static double w(double value, BuildContext context) {
    return ResponsiveBreakpoints.of(context).largerThan(MOBILE)
        ? value
        : value.w;
  }

  static double h(double value, BuildContext context) {
    return ResponsiveBreakpoints.of(context).largerThan(MOBILE)
        ? value
        : value.h;
  }

  static double sp(double value, BuildContext context) {
    return ResponsiveBreakpoints.of(context).largerThan(MOBILE)
        ? value * 0.9
        : value.sp;
  }
}
