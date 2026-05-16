import 'package:flutter/material.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:remixicon/remixicon.dart';

/// 通用重试组件，用于网络请求失败等场景
class RetryWidget extends StatelessWidget {
  /// 错误信息
  final String? message;

  /// 重试回调
  final VoidCallback onRetry;

  /// 是否深色模式
  final bool isDark;

  /// 图标
  final IconData icon;

  const RetryWidget({
    super.key,
    this.message,
    required this.onRetry,
    this.isDark = false,
    this.icon = Remix.wifi_off_line,
  });

  @override
  Widget build(BuildContext context) {
    final secondaryText = isDark
        ? AppColors.darkTextTertiary
        : AppColors.lightTextTertiary;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.rW),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48.rSp, color: secondaryText),
            SizedBox(height: 16.rH),
            Text(
              message ?? '加载失败',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(color: secondaryText),
            ),
            SizedBox(height: 20.rH),
            GestureDetector(
              onTap: onRetry,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.rW,
                  vertical: 10.rH,
                ),
                decoration: BoxDecoration(
                  color: AppColors.darkSecondary,
                  borderRadius: BorderRadius.circular(20.rR),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Remix.refresh_line, size: 16.rSp, color: Colors.white),
                    SizedBox(width: 6.rW),
                    Text(
                      '点击重试',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
