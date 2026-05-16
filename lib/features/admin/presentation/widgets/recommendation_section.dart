import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:remixicon/remixicon.dart';

class RecommendationSection extends StatelessWidget {
  const RecommendationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(40.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: 32.h),
          Expanded(child: _buildVideoTable(context)),
          _buildPagination(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '推荐干预与置顶',
          style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        const Text(
          '管理员可在此调整已发布视频的热度权重（HotScore）或将其设为全局置顶',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildVideoTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        // 在这里我们主要关注已发布的视频 (status = 1)
        final publishedVideos = state.videos; // 这里的列表应该是受 fetchVideos 影响的

        if (state.isProcessing && publishedVideos.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (publishedVideos.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('暂无已发布的视频记录'),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: () =>
                      context.read<AdminCubit>().fetchVideos(status: 1),
                  child: const Text('刷新列表'),
                ),
              ],
            ),
          );
        }

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.02)
                : Colors.black.withValues(alpha: 0.01),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: DataTable(
                      columnSpacing: 60.w,
                      horizontalMargin: 24.w,
                      columns: const [
                        DataColumn(label: Text('视频')),
                        DataColumn(label: Text('当前热度')),
                        DataColumn(label: Text('置顶状态')),
                        DataColumn(label: Text('操作')),
                      ],
                      rows: publishedVideos
                          .map((video) => _buildDataRow(context, video))
                          .toList(),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  DataRow _buildDataRow(BuildContext context, VideoModel video) {
    return DataRow(
      cells: [
        DataCell(
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  image: video.coverUrl.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(video.coverUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
                  color: Colors.grey.withValues(alpha: 0.1),
                ),
              ),
              SizedBox(width: 12.w),
              SizedBox(
                width: 300.w,
                child: Text(
                  video.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        DataCell(
          Text(video.playCount.toString()),
        ), // 假设用播放量代表热度预览，实际 API 返回 hot_score
        DataCell(
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: video.isTop
                  ? Colors.orange.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Text(
              video.isTop ? '已置顶' : '-',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 11.sp,
                fontWeight: video.isTop ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
        DataCell(
          Row(
            children: [
              IconButton(
                tooltip: '调整权重',
                icon: const Icon(
                  Remix.line_chart_line,
                  color: Colors.blue,
                  size: 18,
                ),
                onPressed: () => _showWeightDialog(context, video),
              ),
              IconButton(
                tooltip: video.isTop ? '取消置顶' : '置顶',
                icon: Icon(
                  video.isTop ? Remix.pushpin_2_fill : Remix.pushpin_line,
                  color: Colors.orange,
                  size: 18,
                ),
                onPressed: () => context.read<AdminCubit>().setVideoTop(
                  video.id,
                  !video.isTop,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showWeightDialog(BuildContext context, VideoModel video) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('调整权重: ${video.title}'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: '热度分值 (hot_score)',
            hintText: '输入分值，如 100.5',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              final weight = double.tryParse(controller.text);
              if (weight != null) {
                context.read<AdminCubit>().setVideoWeight(video.id, weight);
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  Widget _buildPagination(BuildContext context) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        final totalPages = (state.videoTotal / 20).ceil();
        if (totalPages <= 1) return const SizedBox.shrink();

        return Padding(
          padding: EdgeInsets.only(top: 24.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: state.videoPage > 1
                    ? () => context.read<AdminCubit>().fetchVideos(
                        page: state.videoPage - 1,
                      )
                    : null,
                icon: const Icon(Remix.arrow_left_s_line),
              ),
              Text('第 ${state.videoPage} / $totalPages 页'),
              IconButton(
                onPressed: state.videoPage < totalPages
                    ? () => context.read<AdminCubit>().fetchVideos(
                        page: state.videoPage + 1,
                      )
                    : null,
                icon: const Icon(Remix.arrow_right_s_line),
              ),
            ],
          ),
        );
      },
    );
  }
}
