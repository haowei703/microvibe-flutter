import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/creator/presentation/bloc/creator_cubit.dart';
import 'package:remixicon/remixicon.dart';

class CreatorSidebar extends StatelessWidget {
  const CreatorSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 240.w,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        border: Border(
          right: BorderSide(
            color: isDark ? Colors.white10 : Colors.black12,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          SizedBox(height: 24.h),
          _buildNavItem(
            context,
            section: CreatorSection.dashboard,
            icon: Remix.dashboard_line,
            activeIcon: Remix.dashboard_fill,
            label: '首页',
          ),
          _buildNavItem(
            context,
            section: CreatorSection.content,
            icon: Remix.video_line,
            activeIcon: Remix.video_fill,
            label: '内容管理',
          ),
          _buildNavItem(
            context,
            section: CreatorSection.comment,
            icon: Remix.chat_3_line,
            activeIcon: Remix.chat_3_fill,
            label: '互动管理',
          ),
          _buildNavItem(
            context,
            section: CreatorSection.tools,
            icon: Remix.tools_line,
            activeIcon: Remix.tools_fill,
            label: '创作服务',
          ),
          const Spacer(),
          _buildUploadButton(context),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      child: Row(
        children: [
          Image.asset(
            'assets/images/logo.png', // Assuming logo exists
            width: 32.w,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Remix.notification_fill, size: 32.w, color: Colors.red),
          ),
          SizedBox(width: 12.w),
          Text(
            '创作者中心',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required CreatorSection section,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    return BlocBuilder<CreatorCubit, CreatorState>(
      builder: (context, state) {
        final isSelected = state.currentSection == section;
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return InkWell(
          onTap: () => context.read<CreatorCubit>().changeSection(section),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? (isDark
                        ? Colors.red.withValues(alpha: 0.1)
                        : Colors.red.withValues(alpha: 0.05))
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Icon(
                  isSelected ? activeIcon : icon,
                  size: 20.w,
                  color: isSelected
                      ? Colors.red
                      : (isDark ? Colors.white70 : Colors.black87),
                ),
                SizedBox(width: 12.w),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isSelected
                        ? Colors.red
                        : (isDark ? Colors.white70 : Colors.black87),
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildUploadButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: ElevatedButton.icon(
        onPressed: () =>
            context.read<CreatorCubit>().changeSection(CreatorSection.tools),
        icon: const Icon(Remix.add_line),
        label: const Text('发布作品'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}
