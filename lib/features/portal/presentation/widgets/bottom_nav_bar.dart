import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';

import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'dart:ui';

/// 底部导航栏项目
class BottomNavItem {
  final String label;
  final String iconPath;
  final String routePath;
  final int badgeCount;

  const BottomNavItem({
    required this.label,
    required this.iconPath,
    required this.routePath,
    this.badgeCount = 0,
  });

  BottomNavItem copyWith({
    String? label,
    String? iconPath,
    String? routePath,
    int? badgeCount,
  }) {
    return BottomNavItem(
      label: label ?? this.label,
      iconPath: iconPath ?? this.iconPath,
      routePath: routePath ?? this.routePath,
      badgeCount: badgeCount ?? this.badgeCount,
    );
  }
}

/// 自定义底部导航栏
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final List<BottomNavItem> items;
  final ValueChanged<int> onTap;
  final bool isHomeTab;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
    this.isHomeTab = false,
  });

  @override
  Widget build(BuildContext context) {
    // 获取安全区域底部高度
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;

    return Container(
      color: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.only(
          left: 12.w,
          right: 12.w,
          bottom: bottomPadding + 9.h,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(36.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Container(
              height: 62.h,
              decoration: BoxDecoration(
                color: isHomeTab
                    ? const Color(0x88161722)
                    : Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(36.r),
                border: Border.all(
                  color: isHomeTab
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.08),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildNavItem(
                      item: items[0],
                      isSelected: currentIndex == 0,
                      onTap: () => onTap(0),
                    ),
                    _buildNavItem(
                      item: items[1],
                      isSelected: currentIndex == 1,
                      onTap: () => onTap(1),
                    ),
                    _buildPlusTab(context),
                    _buildNavItem(
                      item: items[2],
                      isSelected: currentIndex == 2,
                      onTap: () => onTap(2),
                    ),
                    _buildNavItem(
                      item: items[3],
                      isSelected: currentIndex == 3,
                      onTap: () => onTap(3),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BottomNavItem item,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final selectedColor = isHomeTab ? Colors.white : Colors.black;
    final unselectedColor = isHomeTab
        ? Colors.white.withValues(alpha: 0.6)
        : Colors.black.withValues(alpha: 0.4);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: 28.w,
                height: 28.w,
                child: ImageUtils.assetsImage(
                  item.iconPath,
                  color: isSelected ? selectedColor : unselectedColor,
                ),
              ),
              if (item.badgeCount > 0)
                Positioned(
                  top: -4.h,
                  right: -4.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF0050),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 14.w,
                      minHeight: 14.w,
                    ),
                    child: Center(
                      child: Text(
                        item.badgeCount > 99 ? '99+' : '${item.badgeCount}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            item.label,
            style: AppTextStyles.labelSmall.copyWith(
              color: isSelected ? selectedColor : unselectedColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPlusTab(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(RoutePaths.videoUpload.name);
      },
      child: SizedBox(
        width: 44.w,
        height: 32.h,
        child: Container(
          width: 44.w,
          height: 32.h,
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(
              color: isHomeTab ? Colors.white : Colors.black,
              width: 2.5,
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Icon(
              Icons.add,
              color: isHomeTab ? Colors.white : Colors.black,
              size: 20.w,
            ),
          ),
        ),
      ),
    );
  }
}
