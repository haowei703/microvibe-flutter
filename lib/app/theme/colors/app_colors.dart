import 'package:flutter/material.dart';

/// 应用颜色配置 - 仿抖音风格
class AppColors {
  // ============== Light Theme Colors ==============
  static const Color lightPrimary = Color(0xFF000000);
  static const Color lightSecondary = Color(0xFFFF3B5C); // 抖音红
  static const Color lightAccent = Color(0xFF00F2EA); // 抖音青
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF8F8F8);
  static const Color lightCard = Color(0xFFFFFFFF);

  // Text Colors - Light
  static const Color lightTextPrimary = Color(0xFF000000);
  static const Color lightTextSecondary = Color(0xFF666666);
  static const Color lightTextTertiary = Color(0xFF999999);
  static const Color lightTextHint = Color(0xFFCCCCCC);

  // Border & Divider - Light
  static const Color lightBorder = Color(0xFFE5E5E5);
  static const Color lightDivider = Color(0xFFF0F0F0);

  // Status Colors - Light
  static const Color lightSuccess = Color(0xFF52C41A);
  static const Color lightWarning = Color(0xFFFAAD14);
  static const Color lightError = Color(0xFFFF4D4F);
  static const Color lightInfo = Color(0xFF1890FF);

  // ============== Dark Theme Colors ==============
  static const Color darkPrimary = Color(0xFFFFFFFF);
  static const Color darkSecondary = Color(0xFFFF3B5C);
  static const Color darkAccent = Color(0xFF00F2EA);
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF1A1A1A);
  static const Color darkCard = Color(0xFF2A2A2A);

  // Text Colors - Dark
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB3B3B3);
  static const Color darkTextTertiary = Color(0xFF808080);
  static const Color darkTextHint = Color(0xFF4D4D4D);

  // Border & Divider - Dark
  static const Color darkBorder = Color(0xFF333333);
  static const Color darkDivider = Color(0xFF262626);

  // Status Colors - Dark
  static const Color darkSuccess = Color(0xFF52C41A);
  static const Color darkWarning = Color(0xFFFAAD14);
  static const Color darkError = Color(0xFFFF4D4F);
  static const Color darkInfo = Color(0xFF1890FF);

  // ============== Common Colors ==============
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF3B5C), Color(0xFFFF6B9D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF00F2EA), Color(0xFF00C9FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkOverlay = LinearGradient(
    colors: [Color(0x00000000), Color(0xCC000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color shimmerBaseDark = Color(0xFF2A2A2A);
  static const Color shimmerHighlightDark = Color(0xFF3A3A3A);

  // ============== Aliases for Convenience ==============
  static const Color background = darkBackground;
  static const Color secondary = darkSecondary;
}
