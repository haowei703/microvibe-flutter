import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/auth/presentation/widgets/desktop_login_dialog.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_bloc.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_event.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_state.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:microvibe/shared/widgets/menus/hover_menu.dart';
import 'package:microvibe/features/portal/presentation/widgets/profile_hover_menu.dart';
import 'package:microvibe/features/portal/presentation/widgets/list_hover_menu.dart';
import 'package:remixicon/remixicon.dart';

class DesktopTopBar extends StatelessWidget {
  const DesktopTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF161722), // Matching the dark theme in image
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          const Spacer(),
          const _DesktopSearchBar(),
          const Spacer(),
          // Right Actions
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              return authState.maybeWhen(
                authenticated: (user) =>
                    _buildAuthenticatedActions(context, user),
                orElse: () => _buildUnauthenticatedActions(context),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUnauthenticatedActions(BuildContext context) {
    return Row(
      children: [
        _buildPostButton(context),
        const SizedBox(width: 20),
        _buildLoginButton(context),
      ],
    );
  }

  Widget _buildAuthenticatedActions(BuildContext context, user) {
    return BlocProvider(
      create: (context) =>
          getIt<MessagesBloc>()..add(const MessagesEvent.loadMessages()),
      child: BlocBuilder<MessagesBloc, MessagesState>(
        builder: (context, msgState) {
          return Row(
            children: [
              _buildPostButton(context),
              const SizedBox(width: 24),
              _buildMessageIcon(context, msgState),
              const SizedBox(width: 24),
              _buildNotificationIcon(context, msgState),
              const SizedBox(width: 24),
              HoverMenu(
                width: 260,
                targetAnchor: Alignment.bottomRight,
                followerAnchor: Alignment.topRight,
                menu: ProfileHoverMenu(user: user),
                child: UserAvatar(avatarUrl: user.avatar!, size: 36),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return HoverMenu(
      width: 280,
      targetAnchor: Alignment.bottomRight,
      followerAnchor: Alignment.topRight,
      menu: const ProfileHoverMenu(),
      child: ElevatedButton(
        onPressed: () => DesktopLoginDialog.show(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightSecondary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: const Text(
          '登录',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildPostButton(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/upload'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Remix.add_box_line, color: Colors.white, size: 24),
          const SizedBox(height: 2),
          Text(
            '投稿',
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageIcon(BuildContext context, MessagesState state) {
    final items = state.conversations
        .take(5)
        .map(
          (m) => ListHoverItem(
            title: m.title.isNotEmpty ? m.title : '未知会话',
            subtitle: m.subtitle,
            time: m.timeStr,
            avatarUrl: m.avatar,
          ),
        )
        .toList();

    return HoverMenu(
      width: 320,
      targetAnchor: Alignment.bottomRight,
      followerAnchor: Alignment.topRight,
      menu: ListHoverMenu(title: '私信', items: items, emptyText: '暂无消息'),
      child: _buildBadgeIcon(
        Remix.message_3_line,
        '私信',
        state.unreadMessageCount,
      ),
    );
  }

  Widget _buildNotificationIcon(BuildContext context, MessagesState state) {
    final items = state.notifications
        .take(5)
        .map(
          (n) => ListHoverItem(
            title: n.sender.nickname ?? n.sender.username,
            subtitle: n.content ?? _getNotificationContent(n.type),
            time: _formatTime(n.createdAt),
            avatarUrl: n.sender.avatar,
          ),
        )
        .toList();

    return HoverMenu(
      width: 320,
      targetAnchor: Alignment.bottomRight,
      followerAnchor: Alignment.topRight,
      menu: ListHoverMenu(title: '通知', items: items, emptyText: '暂无通知'),
      child: _buildBadgeIcon(
        Remix.notification_3_line,
        '通知',
        state.unreadNotificationCount,
      ),
    );
  }

  Widget _buildBadgeIcon(IconData icon, String label, int count) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            if (count > 0)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppColors.lightSecondary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    count > 99 ? '99+' : count.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  String _getNotificationContent(dynamic type) {
    final typeStr = type.toString();
    if (typeStr.contains('like')) return '赞了你的视频';
    if (typeStr.contains('comment')) return '评论了你的视频';
    if (typeStr.contains('follow')) return '关注了你';
    return '发送了一条通知';
  }

  String _formatTime(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inDays > 0) return '${diff.inDays}天前';
    if (diff.inHours > 0) return '${diff.inHours}小时前';
    if (diff.inMinutes > 0) return '${diff.inMinutes}分钟前';
    return '刚刚';
  }
}

class _DesktopSearchBar extends StatefulWidget {
  const _DesktopSearchBar();

  @override
  State<_DesktopSearchBar> createState() => _DesktopSearchBarState();
}

class _DesktopSearchBarState extends State<_DesktopSearchBar> {
  final FocusNode _focusNode = FocusNode();
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 420,
        height: 40,
        decoration: BoxDecoration(
          color: _isFocused
              ? const Color(0xFF1E1F2E)
              : _isHovered
              ? const Color(0xFF1A1B28)
              : const Color(0xFF12131C),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isFocused
                ? AppColors.lightSecondary.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.05),
            width: 1.2,
          ),
          boxShadow: _isFocused
              ? [
                  BoxShadow(
                    color: AppColors.lightSecondary.withValues(alpha: 0.15),
                    blurRadius: 12,
                    spreadRadius: 0,
                  ),
                ]
              : [],
        ),
        padding: const EdgeInsets.only(left: 16, right: 4),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                focusNode: _focusNode,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                cursorColor: AppColors.lightSecondary,
                decoration: InputDecoration(
                  hintText: '搜索你感兴趣的内容',
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.3),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  filled: true,
                  fillColor: Colors.transparent,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
            // Search Icon/Button
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _isFocused
                    ? AppColors.lightSecondary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Remix.search_line,
                color: _isFocused ? Colors.white : Colors.white54,
                size: 18,
              ),
            ),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}
