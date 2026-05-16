import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'comment_view.dart';

class CommentBottomSheet extends StatelessWidget {
  final int videoId;
  final int commentCount;
  final int? highlightCommentId;

  const CommentBottomSheet({
    super.key,
    required this.videoId,
    required this.commentCount,
    this.highlightCommentId,
  });

  static Future<void> show(
    BuildContext context,
    int videoId,
    int commentCount, {
    int? highlightCommentId,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CommentBottomSheet(
        videoId: videoId,
        commentCount: commentCount,
        highlightCommentId: highlightCommentId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.85,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
          ),
          child: CommentView(
            videoId: videoId,
            commentCount: commentCount,
            scrollController: scrollController,
            onClose: () => Navigator.pop(context),
            highlightCommentId: highlightCommentId,
          ),
        );
      },
    );
  }
}
