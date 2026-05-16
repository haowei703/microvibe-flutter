import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_bloc.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_event.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_state.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/auth/presentation/widgets/desktop_login_dialog.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          initial: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          authenticated: (_) => BlocProvider(
            create: (context) =>
                getIt<MessagesBloc>()..add(const MessagesEvent.startWatching()),
            child: const _MessagesView(),
          ),
          orElse: () => _buildGuestView(context),
        );
      },
    );
  }

  Widget _buildGuestView(BuildContext context) {
    final isDesktop = PlatformUtils.isDesktop || PlatformUtils.isWeb;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: EdgeInsets.all(isDesktop ? 32.0 : 32.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Remix.chat_3_line,
                  size: isDesktop ? 64 : 80.sp,
                  color: Colors.black,
                ),
                SizedBox(height: isDesktop ? 20 : 24.h),
                Text(
                  '登录后查看消息',
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.black),
                ),
                SizedBox(height: isDesktop ? 10 : 12.h),
                Text(
                  '与朋友分享精彩时刻',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.black38,
                  ),
                ),
                SizedBox(height: isDesktop ? 32 : 48.h),
                SizedBox(
                  width: double.infinity,
                  height: isDesktop ? 44 : 48.h,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isDesktop) {
                        DesktopLoginDialog.show(context);
                      } else {
                        context.push(RoutePaths.login.path);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF0050),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      '登 录',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MessagesView extends StatelessWidget {
  const _MessagesView();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<MessagesBloc, MessagesState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: isDark
              ? AppColors.darkBackground
              : AppColors.lightBackground,
          appBar: AppBar(
            backgroundColor: isDark
                ? AppColors.darkBackground
                : AppColors.lightBackground,
            elevation: 0,
            centerTitle: true,
            title: Text(
              '消息',
              style: AppTextStyles.titleLarge.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Remix.search_line,
                  color: isDark ? AppColors.white : AppColors.black,
                  size: 24.sp,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(
                  Remix.add_line,
                  color: isDark ? AppColors.white : AppColors.black,
                  size: 28.sp,
                ),
                onPressed: () {},
              ),
              SizedBox(width: 8.w),
            ],
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, MessagesState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (state.status == MessagesStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == MessagesStatus.failure) {
      return Center(child: Text(state.errorMessage ?? '加载失败'));
    }

    return CustomScrollView(
      slivers: [
        // 互动消息入口（置顶）
        SliverToBoxAdapter(
          child: GestureDetector(
            onTap: () => context.push(RoutePaths.interactions.path),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBackground : Colors.white,
              ),
              child: Row(
                children: [
                  Container(
                    width: 56.w,
                    height: 56.w,
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Remix.notification_3_fill,
                      color: Colors.red,
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '互动消息',
                              style: AppTextStyles.bodyLarge.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 16.sp,
                                color: isDark
                                    ? AppColors.white
                                    : AppColors.black,
                              ),
                            ),
                            if (state.unreadNotificationCount > 0) ...[
                              SizedBox(width: 8.w),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Text(
                                  '${state.unreadNotificationCount}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          _getInteractionSummary(state),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Remix.arrow_right_s_line,
                    color: Colors.grey,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Message List
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final conversation = state.conversations[index];
            return Dismissible(
              key: Key('message_${conversation.id}'),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: EdgeInsets.only(right: 20.w),
                color: Colors.red,
                child: Icon(
                  Remix.delete_bin_line,
                  color: Colors.white,
                  size: 24.sp,
                ),
              ),
              onDismissed: (direction) {
                context.read<MessagesBloc>().add(
                  MessagesEvent.deleteSession(conversation.id),
                );
              },
              child: _MessageTile(
                conversationId: conversation.id,
                imageUrl: conversation.avatar,
                title: conversation.title,
                subtitle: conversation.subtitle,
                time: conversation.timeStr,
                unreadCount: conversation.unreadCount,
              ),
            );
          }, childCount: state.conversations.length),
        ),
      ],
    );
  }

  String _getInteractionSummary(MessagesState state) {
    final notifications = state.notifications;
    if (notifications.isEmpty) {
      return '暂无互动消息';
    }

    final unreadCount = state.unreadNotificationCount;
    if (unreadCount == 0) {
      return '暂无新消息';
    }

    final latestNotification = notifications.first;
    switch (latestNotification.type) {
      case NotificationType.like:
        return '${latestNotification.sender.nickname} 赞了你的视频';
      case NotificationType.comment:
        return '${latestNotification.sender.nickname} 评论了你的视频';
      case NotificationType.follow:
        return '${latestNotification.sender.nickname} 关注了你';
      case NotificationType.mention:
        return '${latestNotification.sender.nickname} 在评论中@了你';
      case NotificationType.system:
        return '系统通知';
    }
  }
}

class _MessageTile extends StatelessWidget {
  final int conversationId;
  final String? imageUrl;
  final String title;
  final String subtitle;
  final String time;
  final int? unreadCount;

  const _MessageTile({
    required this.conversationId,
    this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.time,
    this.unreadCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      leading: Container(
        width: 56.w,
        height: 56.w,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: UserAvatar(avatarUrl: imageUrl, size: 28.r),
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 16.sp,
        ),
      ),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.bodyMedium.copyWith(
          color: isDark
              ? AppColors.darkTextSecondary
              : AppColors.lightTextSecondary,
          fontSize: 14.sp,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            time,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4.h),
          if (unreadCount != null && unreadCount! > 0)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: const Color(0xFFFF0050),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                unreadCount! > 99 ? '99+' : '$unreadCount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      onTap: () {
        context.pushNamed(
          RoutePaths.chat.name,
          pathParameters: {'conversationId': conversationId.toString()},
          queryParameters: {'username': title},
        );
      },
    );
  }
}
