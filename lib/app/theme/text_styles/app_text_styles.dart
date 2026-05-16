import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:microvibe/core/utils/platform_utils.dart';

/// 应用文字样式配置
///
/// 注意：这里使用 getter 而非 static field，是为了确保在不同的 BuildContext
/// 或平台状态切换时，能够动态重新计算响应式单位 (rSp)。
class AppTextStyles {
  /// 获取当前平台对应的字体族
  /// 桌面端和 Web 端统一使用 'DFP King Gothic GB'
  /// 移动端返回 null 以使用系统默认字体
  static String? get _fontFamily {
    if (kIsWeb || PlatformUtils.isDesktop) {
      return 'DFP King Gothic GB';
    }
    return null;
  }

  // ============== Display Styles ==============
  static TextStyle get displayLarge => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 57.rSp,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static TextStyle get displayMedium => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 45.rSp,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static TextStyle get displaySmall => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 36.rSp,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  // ============== Headline Styles ==============
  static TextStyle get headlineLarge => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32.rSp,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );

  static TextStyle get headlineMedium => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 28.rSp,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static TextStyle get headlineSmall => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 24.rSp,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  // ============== Title Styles ==============
  static TextStyle get titleLarge => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 22.rSp,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  static TextStyle get titleMedium => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18.rSp,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  static TextStyle get titleSmall => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16.rSp,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  // ============== Body Styles ==============
  static TextStyle get bodyLarge => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16.rSp,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static TextStyle get bodyMedium => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14.rSp,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static TextStyle get bodySmall => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12.rSp,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  // ============== Label Styles ==============
  static TextStyle get labelLarge => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14.rSp,
    fontWeight: FontWeight.w500,
    height: 1.4,
    letterSpacing: 0.1,
  );

  static TextStyle get labelMedium => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12.rSp,
    fontWeight: FontWeight.w500,
    height: 1.4,
    letterSpacing: 0.1,
  );

  static TextStyle get labelSmall => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 11.rSp,
    fontWeight: FontWeight.w500,
    height: 1.4,
    letterSpacing: 0.1,
  );

  // ============== Custom Styles ==============
  static TextStyle get button => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16.rSp,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
  );

  static TextStyle get caption => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12.rSp,
    fontWeight: FontWeight.normal,
    height: 1.3,
    letterSpacing: 0.2,
  );

  static TextStyle get overline => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10.rSp,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 1.5,
  );

  // ============== Number Styles (for counts) ==============
  static TextStyle get numberLarge => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20.rSp,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );

  static TextStyle get numberMedium => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16.rSp,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );

  static TextStyle get numberSmall => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12.rSp,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );
}
