import 'package:flutter/material.dart';
import 'package:microvibe/features/creator/presentation/utils/creator_center_launcher.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/features/portal/presentation/widgets/bottom_nav_bar.dart';
import 'package:remixicon/remixicon.dart';

class DesktopSidebar extends StatelessWidget {
  final int currentIndex;
  final List<BottomNavItem> items;
  final ValueChanged<int> onTap;

  const DesktopSidebar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240, // Fixed width for desktop sidebar
      decoration: BoxDecoration(
        color: AppColors.black,
        border: Border(
          right: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.lightSecondary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'MicroVibe',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // Navigation Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 8),
              children: [
                _buildSidebarItem(
                  icon: Remix.compass_3_line,
                  label: '推荐',
                  isSelected: currentIndex == 0,
                  onTap: () => onTap(0),
                ),
                _buildSidebarItem(
                  icon: Remix.group_line,
                  label: '朋友',
                  isSelected: currentIndex == 1,
                  onTap: () => onTap(1),
                ),
                _buildSidebarItem(
                  icon: Remix.user_follow_line,
                  label: '关注',
                  isSelected: currentIndex == 2,
                  onTap: () => onTap(2),
                ),
                _buildSidebarItem(
                  icon: Remix.user_3_line,
                  label: '我的',
                  isSelected: currentIndex == 4, // Aligned with branch index 4
                  onTap: () => onTap(3), // 4th item in sidebar
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Divider(color: Colors.white10),
                ),
                _buildSidebarItem(
                  icon: Remix.clapperboard_line,
                  label: '创作者中心',
                  isSelected: false,
                  onTap: () => CreatorCenterLauncher.launch(),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              onTap: () {}, // Navigate to settings
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Remix.settings_3_line,
                      color: Colors.white70,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '设置',
                      style: AppTextStyles.labelLarge.copyWith(
                        fontSize: 14,
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected
                    ? AppColors.lightSecondary
                    : Colors.white.withValues(alpha: 0.6),
                size: 24,
              ),
              SizedBox(width: 16),
              Text(
                label,
                style: AppTextStyles.titleMedium.copyWith(
                  fontSize: 16,
                  color: isSelected
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.6),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
