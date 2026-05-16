import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/creator/presentation/bloc/creator_cubit.dart';
import 'package:remixicon/remixicon.dart';
import 'package:intl/intl.dart';
import 'package:microvibe/features/creator/presentation/widgets/video_edit_dialog.dart';

class VideoManagementSection extends StatefulWidget {
  const VideoManagementSection({super.key});

  @override
  State<VideoManagementSection> createState() => _VideoManagementSectionState();
}

class _VideoManagementSectionState extends State<VideoManagementSection> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CreatorCubit>().fetchMoreVideos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreatorCubit, CreatorState>(
      builder: (context, state) {
        // 根据当前过滤状态筛选视频
        final filteredVideos = state.videoStatusFilter == null
            ? state.myVideos
            : state.myVideos
                  .where((v) => v.status == state.videoStatusFilter)
                  .toList();

        return Container(
          padding: EdgeInsets.all(32.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              SizedBox(height: 24.h),
              _buildFilterTabs(context, state.videoStatusFilter),
              SizedBox(height: 24.h),
              Expanded(child: _buildVideoList(context, filteredVideos, state)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '作品管理',
          style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
        ),
        ElevatedButton.icon(
          onPressed: () =>
              context.read<CreatorCubit>().changeSection(CreatorSection.tools),
          icon: const Icon(Remix.upload_2_line),
          label: const Text('上传视频'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterTabs(BuildContext context, int? currentFilter) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final tabs = [
      {'label': '全部作品', 'status': null},
      {'label': '已发布', 'status': 1},
      {'label': '审核中', 'status': 0},
      {'label': '未通过', 'status': 2},
      {'label': '已下架', 'status': 3},
    ];

    int initialIndex = tabs.indexWhere((t) => t['status'] == currentFilter);
    if (initialIndex == -1) initialIndex = 0;

    return DefaultTabController(
      length: tabs.length,
      initialIndex: initialIndex,
      child: TabBar(
        isScrollable: true,
        dividerColor: Colors.transparent,
        indicatorColor: Colors.red,
        labelColor: Colors.red,
        unselectedLabelColor: isDark ? Colors.white60 : Colors.black45,
        tabs: tabs.map((t) => Tab(text: t['label'] as String)).toList(),
        onTap: (index) {
          final selectedStatus = tabs[index]['status'] as int?;
          context.read<CreatorCubit>().setVideoStatusFilter(selectedStatus);
        },
      ),
    );
  }

  Widget _buildVideoList(
    BuildContext context,
    List<VideoModel> videos,
    CreatorState state,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (videos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Remix.video_line,
              size: 64.w,
              color: isDark
                  ? Colors.white10
                  : Colors.black.withValues(alpha: 0.05),
            ),
            SizedBox(height: 16.h),
            Text(
              '暂无内容',
              style: TextStyle(
                color: isDark ? Colors.white30 : Colors.black26,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      controller: _scrollController,
      itemCount: videos.length + (state.myVideosIsLoadingMore ? 1 : 0),
      separatorBuilder: (context, _) => Divider(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.05),
      ),
      itemBuilder: (context, index) {
        if (index >= videos.length) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 24.h),
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        return _buildVideoItem(context, videos[index], state);
      },
    );
  }

  Widget _buildVideoItem(
    BuildContext context,
    VideoModel video,
    CreatorState state,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondaryColor = isDark ? Colors.white30 : Colors.black45;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Row(
        children: [
          _buildCover(video),
          SizedBox(width: 20.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    _buildStatusBadge(video.status),
                    SizedBox(width: 12.w),
                    _buildInfoItem(
                      Remix.play_line,
                      video.playCount.toString(),
                      secondaryColor,
                    ),
                    SizedBox(width: 12.w),
                    _buildInfoItem(
                      Remix.heart_line,
                      video.likeCount.toString(),
                      secondaryColor,
                    ),
                    SizedBox(width: 12.w),
                    if (video.createdAt != null)
                      Text(
                        DateFormat('yyyy-MM-dd').format(video.createdAt!),
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: secondaryColor,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          _buildActions(context, video, state),
        ],
      ),
    );
  }

  Widget _buildCover(VideoModel video) {
    return Container(
      width: 120.w,
      height: 68.h,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4.r),
        image: video.coverUrl.isNotEmpty
            ? DecorationImage(
                image: NetworkImage(video.coverUrl),
                fit: BoxFit.cover,
              )
            : null,
      ),
    );
  }

  Widget _buildStatusBadge(int status) {
    Color color;
    String text;
    switch (status) {
      case 0:
        color = Colors.orange;
        text = '审核中';
        break;
      case 1:
        color = Colors.green;
        text = '已发布';
        break;
      case 2:
        color = Colors.red;
        text = '不通过';
        break;
      case 3:
        color = Colors.grey;
        text = '已下架';
        break;
      default:
        color = Colors.grey;
        text = '未知';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11.sp),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String value, Color color) {
    return Row(
      children: [
        Icon(icon, size: 14.w, color: color),
        SizedBox(width: 4.w),
        Text(
          value,
          style: TextStyle(fontSize: 12.sp, color: color),
        ),
      ],
    );
  }

  Widget _buildActions(
    BuildContext context,
    VideoModel video,
    CreatorState state,
  ) {
    return Row(
      children: [
        TextButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (innerContext) => BlocProvider.value(
                value: context.read<CreatorCubit>(),
                child: VideoEditDialog(
                  video: video,
                  categories: state.categories,
                ),
              ),
            );
          },
          icon: const Icon(Remix.edit_line, size: 16),
          label: const Text('编辑'),
          style: TextButton.styleFrom(foregroundColor: Colors.blue),
        ),
        TextButton.icon(
          onPressed: () => _showDeleteConfirm(context, video),
          icon: const Icon(Remix.delete_bin_line, size: 16),
          label: const Text('删除'),
          style: TextButton.styleFrom(foregroundColor: Colors.red),
        ),
      ],
    );
  }

  void _showDeleteConfirm(BuildContext context, VideoModel video) {
    showDialog(
      context: context,
      builder: (innerContext) => AlertDialog(
        title: const Text('删除作品'),
        content: Text('确定要删除作品《${video.title}》吗？此操作不可撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(innerContext),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              context.read<CreatorCubit>().deleteVideo(video.id);
              Navigator.pop(innerContext);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('确认删除'),
          ),
        ],
      ),
    );
  }
}
