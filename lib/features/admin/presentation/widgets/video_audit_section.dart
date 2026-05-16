import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:remixicon/remixicon.dart';
import 'package:intl/intl.dart';

class VideoAuditSection extends StatelessWidget {
  const VideoAuditSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AdminCubit, AdminState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.successMessage!),
              backgroundColor: Colors.green,
            ),
          );
          context.read<AdminCubit>().clearMessages();
        }
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: Colors.red,
            ),
          );
          context.read<AdminCubit>().clearMessages();
        }
      },
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            SizedBox(height: 32.h),
            _buildFilterTabs(context),
            SizedBox(height: 24.h),
            Expanded(child: _buildVideoTable(context)),
            _buildPagination(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '内容全量审核',
          style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        const Text(
          '管理员可在此分页查看系统内所有视频，并进行合规性操作',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildFilterTabs(BuildContext context) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        final tabs = [
          {'label': '全部视频', 'status': null},
          {'label': '待审核', 'status': 0}, // 假设 0 是审核中
          {'label': '已发布', 'status': 1},
          {'label': '违规下架', 'status': 3},
        ];

        return Row(
          children: tabs.map((tab) {
            final isSelected = state.videoStatusFilter == tab['status'];
            return Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: ChoiceChip(
                label: Text(tab['label'] as String),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    context.read<AdminCubit>().fetchVideos(
                      status: tab['status'] as int?,
                    );
                  }
                },
                selectedColor: Colors.blue.withValues(alpha: 0.1),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.blue : Colors.grey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                showCheckmark: false,
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildVideoTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        if (state.isProcessing && state.videos.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.videos.isEmpty) {
          return const Center(child: Text('暂无相关视频记录'));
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
                      columnSpacing: 40.w,
                      horizontalMargin: 24.w,
                      columns: const [
                        DataColumn(label: Text('视频')),
                        DataColumn(label: Text('创作者ID')),
                        DataColumn(label: Text('发布时间')),
                        DataColumn(label: Text('状态')),
                        DataColumn(label: Text('操作')),
                      ],
                      rows: state.videos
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
        DataCell(Text(video.userId.toString())),
        DataCell(
          Text(
            video.createdAt != null
                ? DateFormat('yyyy-MM-dd HH:mm').format(video.createdAt!)
                : '-',
          ),
        ),
        DataCell(_buildStatusBadge(video.status)),
        DataCell(
          Row(
            children: [
              if (video.status != 1)
                IconButton(
                  tooltip: '通过',
                  icon: const Icon(
                    Remix.check_line,
                    color: Colors.green,
                    size: 18,
                  ),
                  onPressed: () =>
                      context.read<AdminCubit>().auditVideo(video.id, 1),
                ),
              if (video.status != 3)
                IconButton(
                  tooltip: '下架',
                  icon: const Icon(
                    Remix.close_line,
                    color: Colors.red,
                    size: 18,
                  ),
                  onPressed: () =>
                      context.read<AdminCubit>().auditVideo(video.id, 3),
                ),
            ],
          ),
        ),
      ],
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
      case 3:
        color = Colors.red;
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
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11.sp),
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
