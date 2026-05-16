import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/comment/presentation/widgets/rich_comment_input.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/comment/presentation/bloc/comment_bloc.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:microvibe/shared/widgets/errors/retry_widget.dart';
import 'package:microvibe/shared/widgets/buttons/touch_feedback.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';
import 'package:microvibe/shared/widgets/text/mention_text.dart';
import 'package:remixicon/remixicon.dart';
import 'package:timeago/timeago.dart' as timeago;

class CommentView extends StatefulWidget {
  final int videoId;
  final int commentCount;
  final ScrollController? scrollController;
  final VoidCallback? onClose;
  final bool isDark;
  final int? highlightCommentId;

  const CommentView({
    super.key,
    required this.videoId,
    required this.commentCount,
    this.scrollController,
    this.onClose,
    this.isDark = false,
    this.highlightCommentId,
  });

  @override
  State<CommentView> createState() => _CommentViewState();
}

class _CommentViewState extends State<CommentView> {
  final CommentMentionController _commentController =
      CommentMentionController();
  CommentEntity? _replyToComment;
  final Map<int, GlobalKey> _commentKeys = {};
  final Map<int, int> _replyPages = {};
  final Set<int> _loadingReplies = {};
  bool _hasScrolledToTarget = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _scrollToComment(int commentId, List<CommentEntity> comments) {
    if (_hasScrolledToTarget) return;

    final key = _commentKeys[commentId];
    if (key?.currentContext != null) {
      _hasScrolledToTarget = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Scrollable.ensureVisible(
          key!.currentContext!,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: 0.2,
        );
      });
    }
  }

  void _onReply(CommentEntity comment) {
    setState(() {
      _replyToComment = comment;
    });
  }

  void _cancelReply() {
    setState(() {
      _replyToComment = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CommentBloc>()
        ..add(
          CommentEvent.fetchComments(videoId: widget.videoId, isRefresh: true),
        ),
      child: Builder(
        builder: (context) => Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildCommentList(widget.scrollController)),
            _buildInput(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final textColor = widget.isDark
        ? AppColors.darkTextPrimary
        : AppColors.black;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 16.rH,
        horizontal: 16.rW,
      ), // 使用响应式单位
      child: Row(
        children: [
          BlocBuilder<CommentBloc, CommentState>(
            builder: (context, state) {
              final count = state.comments.isEmpty
                  ? widget.commentCount
                  : state.comments.length;
              return Text(
                '全部评论($count)',
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              );
            },
          ),
          const Spacer(),
          if (widget.onClose != null && !widget.isDark)
            IconButton(
              icon: Icon(Remix.close_line, color: textColor),
              onPressed: widget.onClose,
            ),
        ],
      ),
    );
  }

  Widget _buildCommentList(ScrollController? scrollController) {
    return BlocBuilder<CommentBloc, CommentState>(
      builder: (context, state) {
        // 清除已完成加载的回复 loading 状态
        if (_loadingReplies.isNotEmpty) {
          final loadedIds = state.comments
              .where((c) => c.parentId != null)
              .map((c) => c.rootId)
              .toSet();
          _loadingReplies.removeWhere((id) => loadedIds.contains(id));
        }

        if (state.status == CommentBlocStatus.loading &&
            state.comments.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.darkSecondary),
          );
        }

        if (state.status == CommentBlocStatus.failure &&
            state.comments.isEmpty) {
          return RetryWidget(
            message: state.errorMessage ?? '评论加载失败',
            isDark: widget.isDark,
            onRetry: () => context.read<CommentBloc>().add(
              CommentEvent.fetchComments(
                videoId: widget.videoId,
                isRefresh: true,
              ),
            ),
          );
        }

        if (state.comments.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Remix.message_2_line,
                  size: 48.rSp, // 响应式字体
                  color: widget.isDark
                      ? AppColors.darkTextTertiary
                      : Colors.grey,
                ),
                SizedBox(height: 16.rH),
                Text(
                  '还没有评论开抢吧',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: widget.isDark
                        ? AppColors.darkTextTertiary
                        : AppColors.lightTextTertiary,
                  ),
                ),
              ],
            ),
          );
        }

        final roots = state.comments.where((c) => c.parentId == null).toList();
        final groupedReplies = <int, List<CommentEntity>>{};
        for (final reply in state.comments.where((c) => c.parentId != null)) {
          final rootId = reply.rootId;
          if (rootId != null) {
            groupedReplies.putIfAbsent(rootId, () => []).add(reply);
          }
        }

        final flattenedList = <_CommentDisplayItem>[];
        for (final root in roots) {
          flattenedList.add(
            _CommentDisplayItem(comment: root, isSubComment: false),
          );
          final replies = groupedReplies[root.id] ?? [];
          replies.sort((a, b) => a.createdAt.compareTo(b.createdAt));
          for (final reply in replies) {
            flattenedList.add(
              _CommentDisplayItem(comment: reply, isSubComment: true),
            );
          }
          // 展开更多回复
          if (root.replyCount > replies.length) {
            final remaining = root.replyCount - replies.length;
            flattenedList.add(
              _CommentDisplayItem(
                comment: root,
                isSubComment: true,
                remainingReplies: remaining,
              ),
            );
          }
        }

        // 如果有 highlightCommentId，尝试滚动到目标评论
        if (widget.highlightCommentId != null && !_hasScrolledToTarget) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _scrollToComment(widget.highlightCommentId!, state.comments);
          });
        }

        return ListView.builder(
          controller: scrollController,
          padding: EdgeInsets.symmetric(vertical: 8.rH),
          itemCount: flattenedList.length,
          itemBuilder: (context, index) {
            final item = flattenedList[index];

            if (item.isLoadMore) {
              return _buildLoadMoreReplies(
                context,
                rootId: item.comment.id,
                remaining: item.remainingReplies,
              );
            }

            final commentId = item.comment.id;

            // 为每个评论创建 GlobalKey
            if (!_commentKeys.containsKey(commentId)) {
              _commentKeys[commentId] = GlobalKey();
            }

            final isHighlighted = widget.highlightCommentId == commentId;

            return Container(
              key: _commentKeys[commentId],
              color: isHighlighted
                  ? (widget.isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : Colors.blue.withValues(alpha: 0.1))
                  : Colors.transparent,
              child: _CommentItem(
                comment: item.comment,
                isSubComment: item.isSubComment,
                isDark: widget.isDark,
                onReply: () => _onReply(item.comment),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLoadMoreReplies(
    BuildContext context, {
    required int rootId,
    required int remaining,
  }) {
    if (_loadingReplies.contains(rootId)) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 12.rH),
        child: LoadingAnimation(),
      );
    }
    return GestureDetector(
      onTap: () {
        setState(() => _loadingReplies.add(rootId));
        final currentPage = (_replyPages[rootId] ?? 0) + 1;
        _replyPages[rootId] = currentPage;
        final pageSize = 3 + (currentPage - 1) * 3;
        context.read<CommentBloc>().add(
          CommentEvent.fetchReplies(
            commentId: rootId,
            page: 1,
            pageSize: pageSize,
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(
          left: 16.rW + 40.rW,
          right: 16.rW,
          top: 4.rH,
          bottom: 12.rH,
        ),
        child: Row(
          children: [
            Container(width: 20.rW, height: 1, color: AppColors.darkSecondary),
            SizedBox(width: 8.rW),
            Text(
              '展开$remaining条回复',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.darkSecondary,
                fontWeight: FontWeight.w600,
                fontSize: 12.rSp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(BuildContext context) {
    return RichCommentInput(
      controller: _commentController,
      replyToUserName:
          _replyToComment?.userName ?? (_replyToComment != null ? '匿名' : null),
      isDark: widget.isDark,
      enableMention: true,
      onSend: () => _handlePostComment(context),
      onCancelReply: _cancelReply,
    );
  }

  void _handlePostComment(BuildContext context) {
    final content = _commentController.text.trim();
    if (content.isNotEmpty) {
      context.read<CommentBloc>().add(
        CommentEvent.postComment(
          videoId: widget.videoId,
          content: content,
          parentId: _replyToComment?.id,
          replyToUserId: _replyToComment?.userId,
        ),
      );
      _commentController.clear();
      _cancelReply();
      FocusScope.of(context).unfocus();
    }
  }
}

class _CommentDisplayItem {
  final CommentEntity comment;
  final bool isSubComment;
  final int remainingReplies;
  bool get isLoadMore => remainingReplies > 0;
  _CommentDisplayItem({
    required this.comment,
    required this.isSubComment,
    this.remainingReplies = 0,
  });
}

class _CommentItem extends StatelessWidget {
  final CommentEntity comment;
  final bool isSubComment;
  final VoidCallback onReply;
  final bool isDark;

  const _CommentItem({
    required this.comment,
    required this.isSubComment,
    required this.onReply,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final currentUserId = authState.maybeWhen(
      authenticated: (user) => user.id,
      orElse: () => null,
    );
    final isMe = currentUserId != null && currentUserId == comment.userId;
    final textColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final secondaryTextColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final tertiaryTextColor = isDark
        ? AppColors.darkTextTertiary
        : AppColors.lightTextTertiary;

    return TouchFeedback(
      onTap: onReply,
      borderRadius: BorderRadius.zero,
      pressedColor: isDark
          ? Colors.white.withValues(alpha: 0.06)
          : Colors.black.withValues(alpha: 0.04),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: 16.rH,
          left: isSubComment ? (16.rW + 40.rW) : 16.rW,
          right: 16.rW,
          top: 4.rH,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserAvatar(
              avatarUrl: comment.userAvatar,
              size: isSubComment ? 20 : 28,
            ),
            SizedBox(width: 8.rW),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        comment.userName ?? '匿名',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: secondaryTextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: isSubComment ? 11.rSp : 12.rSp,
                        ),
                      ),
                      if (isMe)
                        Padding(
                          padding: EdgeInsets.only(left: 4.rW),
                          child: Text(
                            ' (我)',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.darkSecondary,
                              fontSize: 9.rSp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      // 只有嵌套回复（回复的回复）才显示 ► 被回复者
                      if (isSubComment &&
                          comment.parentId != comment.rootId &&
                          comment.replyToUserName != null) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.rW),
                          child: Icon(
                            Remix.arrow_right_s_fill,
                            size: isSubComment ? 12.rSp : 14.rSp,
                            color: tertiaryTextColor,
                          ),
                        ),
                        Text(
                          comment.replyToUserName!,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: secondaryTextColor,
                            fontWeight: FontWeight.bold,
                            fontSize: isSubComment ? 11.rSp : 12.rSp,
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 2.rH),
                  MentionText(
                    text: comment.content,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: textColor,
                      height: 1.4,
                      fontSize: isSubComment ? 13.rSp : 14.rSp,
                    ),
                  ),
                  SizedBox(height: 4.rH),
                  Row(
                    children: [
                      Text(
                        timeago.format(comment.createdAt, locale: 'zh_CN'),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: tertiaryTextColor,
                          fontSize: 10.rSp,
                        ),
                      ),
                      SizedBox(width: 16.rW),
                      Text(
                        '回复',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: secondaryTextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 10.rSp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.rW),
            GestureDetector(
              onTap: () => context.read<CommentBloc>().add(
                CommentEvent.likeComment(commentId: comment.id),
              ),
              child: Column(
                children: [
                  Icon(
                    comment.isLiked == true
                        ? Remix.heart_3_fill
                        : Remix.heart_3_line,
                    size: 16.rSp,
                    color: comment.isLiked == true
                        ? AppColors.darkSecondary
                        : tertiaryTextColor,
                  ),
                  Text(
                    '${comment.likeCount}',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: tertiaryTextColor,
                      fontSize: 10.rSp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
