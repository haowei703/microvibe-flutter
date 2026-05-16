import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/comment/data/models/comment_model.dart';
import 'package:microvibe/features/creator/presentation/bloc/creator_cubit.dart';
import 'package:remixicon/remixicon.dart';
import 'package:timeago/timeago.dart' as timeago;

class CommentManagementSection extends StatelessWidget {
  const CommentManagementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreatorCubit, CreatorState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(32.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '互动管理',
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24.h),
              Expanded(
                child: _buildCommentList(context, state.receivedComments),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCommentList(BuildContext context, List<CommentModel> comments) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (comments.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Remix.chat_smile_2_line,
              size: 64.w,
              color: isDark
                  ? Colors.white10
                  : Colors.black.withValues(alpha: 0.05),
            ),
            SizedBox(height: 16.h),
            Text(
              '暂无评论',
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
      itemCount: comments.length,
      separatorBuilder: (context, _) => Divider(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.05),
      ),
      itemBuilder: (context, index) {
        return _buildCommentItem(context, comments[index]);
      },
    );
  }

  Widget _buildCommentItem(BuildContext context, CommentModel comment) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondaryColor = isDark ? Colors.white30 : Colors.black45;
    final primaryTextColor = isDark ? Colors.white : Colors.black87;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: Colors.grey.withValues(alpha: 0.2),
            backgroundImage: comment.user?.avatar != null
                ? NetworkImage(comment.user!.avatar!)
                : null,
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      comment.user?.nickname ?? comment.userName ?? '未知用户',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      timeago.format(comment.createdAt, locale: 'zh'),
                      style: TextStyle(fontSize: 12.sp, color: secondaryColor),
                    ),
                    // Note: CommentModel might not have isPinned directly in the generic version
                    // But we can check status or other fields if available
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  comment.content,
                  style: TextStyle(
                    fontSize: 15.sp,
                    height: 1.5,
                    color: primaryTextColor,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.02)
                        : Colors.black.withValues(alpha: 0.01),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Icon(Remix.video_line, size: 16.w, color: secondaryColor),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          // Note: CommentModel might not have videoTitle directly
                          '在视频 #${comment.videoId} 中评论',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: secondaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 32.w),
          _buildCommentActions(context, comment, secondaryColor),
        ],
      ),
    );
  }

  Widget _buildCommentActions(
    BuildContext context,
    CommentModel comment,
    Color iconColor,
  ) {
    return Column(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(Remix.pushpin_line, size: 20.w, color: iconColor),
          tooltip: '置顶评论',
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Remix.delete_bin_line, size: 20.w, color: iconColor),
          tooltip: '删除评论',
        ),
      ],
    );
  }
}
