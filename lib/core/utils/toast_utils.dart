import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

/// Toast 工具类
class ToastUtils {
  ToastUtils._();

  static FToast? _fToast;

  /// [offsetY] 垂直偏移量，默认为 8.h
  static PositionedToastBuilder buildPositionedToast({double? offsetY}) {
    return (BuildContext context, Widget child, ToastGravity? gravity) {
      final safeAreaTop = MediaQuery.of(context).padding.top;
      final safeAreaBottom = MediaQuery.of(context).padding.bottom;
      final offset = offsetY ?? 36.h;

      switch (gravity) {
        case ToastGravity.TOP:
        case ToastGravity.TOP_LEFT:
        case ToastGravity.TOP_RIGHT:
          return Positioned(
            top: safeAreaTop + offset,
            left: 24.w,
            right: 24.w,
            child: child,
          );
        case ToastGravity.BOTTOM:
        case ToastGravity.BOTTOM_LEFT:
        case ToastGravity.BOTTOM_RIGHT:
          return Positioned(
            bottom: safeAreaBottom + offset,
            left: 24.w,
            right: 24.w,
            child: child,
          );
        case ToastGravity.CENTER:
        case ToastGravity.CENTER_LEFT:
        case ToastGravity.CENTER_RIGHT:
          return Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: child,
              ),
            ),
          );
        default:
          // 默认使用 TOP 位置
          return Positioned(
            top: safeAreaTop + offset,
            left: 24.w,
            right: 24.w,
            child: child,
          );
      }
    };
  }

  /// 初始化 FToast，每次都重新创建以确保 context 有效
  static void init(BuildContext context) {
    // 通过 GlobalKey 获取最新的 context
    if (context.mounted) {
      try {
        // 尝试获取 Overlay，使用 rootOverlay: true
        final overlay = Overlay.of(context, rootOverlay: true);
        if (overlay.mounted) {
          _fToast = FToast();
          _fToast!.init(context);
        }
      } catch (e) {
        // Overlay 不可用，_fToast 保持为 null，将使用降级方案
        _fToast = null;
      }
    }
  }

  /// 显示普通 Toast
  static void show(
    String message, {
    Toast length = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: length,
      gravity: gravity,
      backgroundColor: Colors.grey[800],
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  /// 显示成功 Toast
  static void success(
    String message, {
    Duration duration = const Duration(seconds: 2),
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    if (_fToast == null) {
      // 降级方案：使用简单 Toast
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        backgroundColor: const Color(0xFF1E4421),
        textColor: const Color(0xFF48DC54),
        fontSize: 14.0,
      );
      return;
    }

    _fToast!.showToast(
      child: _CustomToast.success(message),
      gravity: gravity,
      toastDuration: duration,
      positionedToastBuilder: buildPositionedToast(),
    );
  }

  /// 显示错误 Toast
  static void error(
    String message, {
    Duration duration = const Duration(seconds: 2),
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    if (_fToast == null) {
      // 降级方案：使用简单 Toast
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        backgroundColor: const Color(0xFF321313),
        textColor: const Color(0xFFFF5D5D),
        fontSize: 14.0,
      );
      return;
    }

    _fToast!.showToast(
      child: _CustomToast.error(message),
      gravity: gravity,
      toastDuration: duration,
      positionedToastBuilder: buildPositionedToast(),
    );
  }

  /// 显示警告 Toast
  static void warning(
    String message, {
    Duration duration = const Duration(seconds: 2),
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    if (_fToast == null) {
      // 降级方案：使用简单 Toast
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        backgroundColor: const Color(0xFF322813),
        textColor: const Color(0xFFF16D14),
        fontSize: 14.0,
      );
      return;
    }

    _fToast!.showToast(
      child: _CustomToast.warning(message),
      gravity: gravity,
      toastDuration: duration,
      positionedToastBuilder: buildPositionedToast(),
    );
  }

  /// 显示信息 Toast
  static void info(
    String message, {
    Toast length = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: length,
      gravity: gravity,
      backgroundColor: Colors.blue,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  /// 取消当前显示的 Toast
  static void cancel() {
    Fluttertoast.cancel();
  }

  /// 显示自定义 Widget Toast
  static void showCustom({
    required Widget child,
    ToastGravity gravity = ToastGravity.TOP,
    Duration duration = const Duration(seconds: 2),
    PositionedToastBuilder? positionedToastBuilder,
  }) {
    if (_fToast == null) {
      throw Exception('ToastUtils 初始化失败，请确保 AppRouter.navigatorKey 可用');
    }

    _fToast!.showToast(
      child: child,
      gravity: gravity,
      toastDuration: duration,
      positionedToastBuilder: positionedToastBuilder,
    );
  }

  /// 移除自定义 Toast
  static void removeCustomToast() {
    _fToast?.removeCustomToast();
  }

  /// 移除所有排队中的 Toast
  static void removeQueuedCustomToasts() {
    _fToast?.removeQueuedCustomToasts();
  }
}

/// 自定义 Toast 样式（基于 Figma 设计规范）
class _CustomToast {
  _CustomToast._();

  /// 成功样式 Toast
  /// 设计规范：
  /// - 背景：#1E4421（深绿）
  /// - 边框：#48DC54（亮绿，1px）
  /// - 文字：#48DC54
  /// - 图标：白色对勾
  static Widget success(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1E4421), // 深绿背景
        border: Border.all(color: const Color(0xFF48DC54), width: 1), // 亮绿边框
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
          const SizedBox(width: 8.0),
          Flexible(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFF48DC54), // 亮绿文字
                fontSize: 14,
                height: 22 / 14, // line-height 22px
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 错误样式 Toast
  /// 设计规范：
  /// - 背景：#321313（深红）
  /// - 边框：#FF5D5D（亮红，1px）
  /// - 文字：#FF5D5D
  /// - 图标：白色关闭
  static Widget error(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF321313), // 深红背景
        border: Border.all(color: const Color(0xFFFF5D5D), width: 1), // 亮红边框
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.cancel_outlined, color: Colors.white, size: 20),
          const SizedBox(width: 8.0),
          Flexible(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFFFF5D5D), // 亮红文字
                fontSize: 14,
                height: 22 / 14, // line-height 22px
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 警告样式 Toast
  /// 设计规范：
  /// - 背景：#322813（深橙）
  /// - 边框：#F16D14（亮橙，1px）
  /// - 文字：#F16D14
  /// - 图标：白色警告
  static Widget warning(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF322813), // 深橙背景
        border: Border.all(color: const Color(0xFFF16D14), width: 1), // 亮橙边框
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, color: Colors.white, size: 20),
          const SizedBox(width: 8.0),
          Flexible(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFFF16D14), // 亮橙文字
                fontSize: 14,
                height: 22 / 14, // line-height 22px
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
