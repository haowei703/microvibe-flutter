import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';

class IconButtonWidget extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? iconColor;
  final Color? backgroundColor;
  final double? size;
  final double? iconSize;
  final String? tooltip;
  final EdgeInsetsGeometry? padding;

  const IconButtonWidget({
    super.key,
    required this.icon,
    this.onPressed,
    this.iconColor,
    this.backgroundColor,
    this.size,
    this.iconSize,
    this.tooltip,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultIconColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Material(
      color: backgroundColor ?? Colors.transparent,
      borderRadius: BorderRadius.circular(size ?? 48.r),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(size ?? 48.r),
        child: Container(
          width: size ?? 48.r,
          height: size ?? 48.r,
          padding: padding,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: iconSize ?? 24.sp,
            color: iconColor ?? defaultIconColor,
          ),
        ),
      ),
    );
  }
}
