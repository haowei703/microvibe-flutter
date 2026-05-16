import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';

class UserAvatar extends StatelessWidget {
  final String? avatarUrl;
  final double size;
  final double? borderWidth;
  final Color? borderColor;
  final VoidCallback? onTap;
  final bool showShadow;

  const UserAvatar({
    super.key,
    this.avatarUrl,
    this.size = 40,
    this.borderWidth,
    this.borderColor,
    this.onTap,
    this.showShadow = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveSize = size.rR;

    Widget avatarChild = Container(
      width: effectiveSize,
      height: effectiveSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.background,
        border: (borderWidth != null && borderColor != null)
            ? Border.all(color: borderColor!, width: borderWidth!)
            : null,
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: ImageUtils.networkImage(
          avatarUrl ?? '',
          width: effectiveSize,
          height: effectiveSize,
          fit: BoxFit.cover,
          errorWidget: _buildPlaceholder(effectiveSize),
        ),
      ),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: avatarChild,
      );
    }

    return avatarChild;
  }

  Widget _buildPlaceholder(double effectiveSize) {
    return Container(
      width: effectiveSize,
      height: effectiveSize,
      color: Colors.white.withValues(alpha: 0.1),
      child: Icon(
        Remix.user_3_fill,
        size: effectiveSize * 0.6,
        color: Colors.white38,
      ),
    );
  }
}
