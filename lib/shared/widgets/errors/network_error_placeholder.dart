import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';

class NetworkErrorPlaceholder extends StatelessWidget {
  final VoidCallback onRetry;

  const NetworkErrorPlaceholder({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.wifiOff,
            size: 64.w,
            color: AppColors.white.withValues(alpha: 0.7),
          ),
          SizedBox(height: 16.h),
          Text(
            '请检查网络连接后重试',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.white.withValues(alpha: 0.9),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          GestureDetector(
            onTap: onRetry,
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.refreshCw,
                size: 24.w,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
