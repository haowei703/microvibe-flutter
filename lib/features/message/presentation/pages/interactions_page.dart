import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_bloc.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_event.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_state.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';
import 'package:intl/intl.dart';

class InteractionsPage extends StatelessWidget {
  const InteractionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<MessagesBloc>()..add(const MessagesEvent.startWatching()),
      child: const _InteractionsView(),
    );
  }
}

class _InteractionsView extends StatefulWidget {
  const _InteractionsView();

  @override
  State<_InteractionsView> createState() => _InteractionsViewState();
}

class _InteractionsViewState extends State<_InteractionsView> {
  InteractionFilter _currentFilter = InteractionFilter.all;
  bool _isFilterOpen = false;
  NavigatorState? _filterNavigator;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.lightBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Remix.arrow_left_line,
            color: isDark ? AppColors.white : AppColors.black,
          ),
          onPressed: () => context.pop(),
        ),
        title: GestureDetector(
          onTap: () => _toggleFilterMenu(context, isDark),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '互动消息',
                style: AppTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
              SizedBox(width: 4.w),
              AnimatedRotation(
                turns: _isFilterOpen ? 0 : 0.5,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                child: Icon(
                  Remix.triangle_fill,
                  size: 12.sp,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<MessagesBloc, MessagesState>(
        builder: (context, state) {
          if (state.status == MessagesStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          final notifications = _applyFilter(state.notifications);
          if (notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Remix.notification_line,
                    size: 64.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    '暂无互动消息',
                    style: AppTextStyles.bodyLarge.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            itemCount: notifications.length,
            separatorBuilder: (context, index) => Divider(
              height: 1.h,
              color: isDark ? Colors.white10 : Colors.black12,
            ),
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return _InteractionItem(
                notification: notification,
                isDark: isDark,
              );
            },
          );
        },
      ),
    );
  }

  void _toggleFilterMenu(BuildContext context, bool isDark) {
    if (_isFilterOpen) {
      _filterNavigator?.maybePop();
      return;
    }
    _showFilterMenu(context, isDark);
  }

  void _showFilterMenu(BuildContext context, bool isDark) {
    setState(() => _isFilterOpen = true);
    _filterNavigator = Navigator.of(context, rootNavigator: true);

    final topOffset = kToolbarHeight + MediaQuery.of(context).padding.top;

    showGeneralDialog<InteractionFilter>(
      context: context,
      barrierDismissible: false,
      barrierLabel: '关闭筛选',
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (ctx, anim, secondaryAnim) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (ctx, anim, secondaryAnim, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return Stack(
          children: [
            // 自定义遮罩，仅覆盖标题栏以下区域
            Positioned(
              top: topOffset,
              left: 0,
              right: 0,
              bottom: 0,
              child: FadeTransition(
                opacity: curved,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(ctx).pop(),
                  child: Container(color: Colors.black.withValues(alpha: 0.3)),
                ),
              ),
            ),
            // 弹出面板
            Positioned(
              top: topOffset,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: curved,
                child: SizeTransition(
                  sizeFactor: curved,
                  axisAlignment: -1.0,
                  child: Material(
                    color: isDark ? const Color(0xFF1F1F1F) : Colors.white,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(12.r),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: InteractionFilter.values.map((filter) {
                        final isSelected = _currentFilter == filter;
                        return InkWell(
                          onTap: () => Navigator.of(ctx).pop(filter),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 14.h,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _filterIcon(filter),
                                  size: 20.sp,
                                  color: isDark
                                      ? Colors.white70
                                      : Colors.black54,
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Text(
                                    filter.label,
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Icon(
                                    Remix.check_line,
                                    size: 18.sp,
                                    color: AppColors.secondary,
                                  ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ).then((selected) {
      if (mounted) {
        setState(() => _isFilterOpen = false);
      }
      _filterNavigator = null;
      if (selected != null && selected != _currentFilter) {
        setState(() => _currentFilter = selected);
      }
    });
  }

  IconData _filterIcon(InteractionFilter filter) {
    switch (filter) {
      case InteractionFilter.all:
        return Remix.notification_line;
      case InteractionFilter.like:
        return Remix.heart_line;
      case InteractionFilter.mention:
        return Remix.at_line;
      case InteractionFilter.receivedComment:
        return Remix.chat_3_line;
      case InteractionFilter.sentComment:
        return Remix.send_plane_line;
    }
  }

  List<NotificationEntity> _applyFilter(
    List<NotificationEntity> notifications,
  ) {
    switch (_currentFilter) {
      case InteractionFilter.all:
        return notifications;
      case InteractionFilter.like:
        return notifications
            .where((n) => n.type == NotificationType.like)
            .toList();
      case InteractionFilter.mention:
        return notifications
            .where((n) => n.type == NotificationType.mention)
            .toList();
      case InteractionFilter.receivedComment:
        return notifications
            .where((n) => n.type == NotificationType.comment)
            .toList();
      case InteractionFilter.sentComment:
        return [];
    }
  }
}

class _InteractionItem extends StatelessWidget {
  final NotificationEntity notification;
  final bool isDark;

  const _InteractionItem({required this.notification, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _handleTap(context),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        color: notification.isRead
            ? Colors.transparent
            : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                UserAvatar(avatarUrl: notification.sender.avatar, size: 48.w),
                if (notification.sender.isVerified)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 16.w,
                      height: 16.w,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark
                              ? AppColors.darkBackground
                              : AppColors.lightBackground,
                          width: 2.w,
                        ),
                      ),
                      child: Icon(
                        Remix.check_line,
                        size: 10.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          notification.sender.nickname ?? '未知用户',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.white : AppColors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    _buildSubtitle(),
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDark ? Colors.white70 : Colors.black87,
                      fontSize: 14.sp,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text(
                        _formatTime(notification.createdAt),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (notification.videoCoverUrl != null &&
                notification.videoCoverUrl!.isNotEmpty) ...[
              SizedBox(width: 12.w),
              _buildVideoCover(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCover() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: ImageUtils.networkImage(
            notification.videoCoverUrl!,
            width: 60.w,
            height: 80.h,
            fit: BoxFit.cover,
            errorWidget: Container(
              width: 60.w,
              height: 80.h,
              color: Colors.grey[300],
              child: Icon(Remix.video_line, color: Colors.grey),
            ),
          ),
        ),
        if (!notification.isRead)
          Positioned(
            top: 4.h,
            right: 4.w,
            child: Container(
              width: 8.w,
              height: 8.w,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  String _buildSubtitle() {
    // 评论/@提及：显示具体的回复内容
    if (notification.type == NotificationType.comment ||
        notification.type == NotificationType.mention) {
      final content = notification.commentContent;
      if (content != null && content.isNotEmpty) {
        return '回复: $content';
      }
    }
    // 点赞、关注、系统：显示通知 content
    return notification.content ?? '';
  }

  void _handleTap(BuildContext context) {
    if (notification.videoId == null) return;
    final bloc = getIt<VideoFeedBloc>()
      ..feedType = VideoFeedType.detail
      ..add(VideoFeedEvent.loadSingleVideo(videoId: notification.videoId!));
    context.pushNamed(
      RoutePaths.videoDetail.name,
      extra: {'bloc': bloc, 'index': 0},
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return '刚刚';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}分钟前';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}小时前';
    } else if (difference.inDays == 1) {
      return '昨天 ${DateFormat('HH:mm').format(dateTime)}';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}天前';
    } else {
      return DateFormat('MM-dd HH:mm').format(dateTime);
    }
  }
}
