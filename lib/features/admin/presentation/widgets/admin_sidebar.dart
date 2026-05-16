import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:remixicon/remixicon.dart';

class AdminSidebar extends StatelessWidget {
  const AdminSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 280.w,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111827) : Colors.white,
        border: Border(
          right: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
        ),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              children: [
                _buildNavItem(
                  context,
                  section: AdminSection.videoAudit,
                  icon: Remix.shield_user_fill,
                  label: '内容审核',
                ),
                _buildNavItem(
                  context,
                  section: AdminSection.userManagement,
                  icon: Remix.user_settings_fill,
                  label: '用户管理',
                ),
                _buildNavItem(
                  context,
                  section: AdminSection.reports,
                  icon: Remix.error_warning_fill,
                  label: '举报处理',
                ),
                _buildNavItem(
                  context,
                  section: AdminSection.searchMaintenance,
                  icon: Remix.search_eye_fill,
                  label: '热搜维护',
                ),
                _buildNavItem(
                  context,
                  section: AdminSection.recommendation,
                  icon: Remix.flashlight_fill,
                  label: '推荐干预',
                ),
              ],
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32.w),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Remix.user_star_fill, color: Colors.white, size: 24.w),
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MicroVibe',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              Text(
                '管理后台',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required AdminSection section,
    required IconData icon,
    required String label,
  }) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        final isSelected = state.currentSection == section;
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          child: InkWell(
            onTap: () => context.read<AdminCubit>().changeSection(section),
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.red.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 20.w,
                    color: isSelected
                        ? Colors.red
                        : (isDark ? Colors.white70 : Colors.black54),
                  ),
                  SizedBox(width: 16.w),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isSelected
                          ? Colors.red
                          : (isDark ? Colors.white70 : Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.05),
          ),
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey,
            child: Icon(Remix.admin_line, color: Colors.white, size: 16),
          ),
          SizedBox(width: 12.w),
          const Expanded(
            child: Text(
              '超级管理员',
              style: TextStyle(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Remix.logout_box_r_line,
              size: 20,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
