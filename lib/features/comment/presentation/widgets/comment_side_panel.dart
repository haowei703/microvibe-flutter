import 'package:flutter/material.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'comment_view.dart';

class CommentSidePanel extends StatefulWidget {
  final int videoId;
  final int commentCount;
  final VoidCallback onClose;

  const CommentSidePanel({
    super.key,
    required this.videoId,
    required this.commentCount,
    required this.onClose,
  });

  @override
  State<CommentSidePanel> createState() => _CommentSidePanelState();
}

class _CommentSidePanelState extends State<CommentSidePanel>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
      initialIndex: 2,
      vsync: this,
    ); // 默认选中 "评论"
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 450, // 桌面端给足够的固定宽度
      height: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.darkBackground,
        border: Border(left: BorderSide(color: Color(0xFF262626), width: 1)),
      ),
      child: Column(
        children: [
          // Header with Tabs and Close button
          _buildHeader(),
          // Content areas based on tabs
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPlaceholder('详情'),
                _buildPlaceholder('TA的作品'),
                CommentView(
                  videoId: widget.videoId,
                  commentCount: widget.commentCount,
                  isDark: true,
                  onClose: widget.onClose,
                ),
                _buildPlaceholder('相关推荐'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 60, // 头部高度在桌面端可以固定
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF262626), width: 1)),
      ),
      child: Stack(
        children: [
          Center(
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.center,
              dividerColor: Colors.transparent,
              indicatorColor: AppColors.darkSecondary,
              indicatorSize: TabBarIndicatorSize.label,
              labelColor: AppColors.darkTextPrimary,
              unselectedLabelColor: AppColors.darkTextSecondary,
              labelStyle: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: AppTextStyles.bodyMedium,
              tabs: const [
                Tab(text: '详情'),
                Tab(text: 'TA的作品'),
                Tab(text: '评论'),
                Tab(text: '相关推荐'),
              ],
            ),
          ),
          Positioned(
            right: 8,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: const Icon(Icons.close, color: AppColors.darkTextPrimary),
              onPressed: widget.onClose,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder(String title) {
    return Center(
      child: Text(
        '这是 $title 区域',
        style: AppTextStyles.bodyLarge.copyWith(
          color: AppColors.darkTextSecondary,
        ),
      ),
    );
  }
}
