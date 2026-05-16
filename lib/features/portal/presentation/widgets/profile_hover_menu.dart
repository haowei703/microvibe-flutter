import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/auth/presentation/widgets/desktop_login_dialog.dart';
import 'package:remixicon/remixicon.dart';

class ProfileHoverMenu extends StatefulWidget {
  final UserEntity? user;

  const ProfileHoverMenu({super.key, this.user});

  @override
  State<ProfileHoverMenu> createState() => _ProfileHoverMenuState();
}

class _ProfileHoverMenuState extends State<ProfileHoverMenu> {
  bool _saveLoginInfo = true;

  @override
  Widget build(BuildContext context) {
    // 未登录时显示简化菜单
    if (widget.user == null) {
      return _buildGuestMenu(context);
    }

    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: const Color(0xFF252632),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: Colors.white12, height: 1),
          ),
          _buildMenuSection([
            _MenuItem(
              Remix.heart_3_fill,
              '我的喜欢',
              iconColor: Colors.pink,
              count: widget.user?.likesCount.toString(),
            ),
            _MenuItem(
              Remix.star_fill,
              '我的收藏',
              iconColor: Colors.amber,
              count: widget.user?.favoriteCount.toString(),
            ),
            _MenuItem(
              Remix.history_line,
              '观看历史',
              iconColor: Colors.green,
              count: '30天内',
            ),
            _MenuItem(
              Remix.video_fill,
              '我的作品',
              iconColor: Colors.blue,
              count: widget.user?.videoCount.toString(),
            ),
          ]),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: Colors.white12, height: 1),
          ),
          _buildMenuSection([_MenuItem(Remix.bill_line, '我的订单')]),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: Colors.white12, height: 1),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.of(context, rootNavigator: true).maybePop();
                  context.push(RoutePaths.settings.path);
                },
                borderRadius: BorderRadius.circular(8),
                hoverColor: Colors.white.withValues(alpha: 0.05),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  child: Row(
                    children: [
                      Icon(
                        Remix.settings_3_line,
                        color: Colors.white70,
                        size: 18,
                      ),
                      SizedBox(width: 12),
                      Text(
                        '设置',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: Colors.white12, height: 1),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: InkWell(
              onTap: () => _confirmLogout(context),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    const Icon(
                      Remix.logout_box_r_line,
                      color: Colors.white70,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '退出登录',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Text(
                      '保存登录信息',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Transform.scale(
                      scale: 0.6,
                      child: CupertinoSwitch(
                        value: _saveLoginInfo,
                        activeTrackColor: AppColors.lightSecondary,
                        onChanged: (v) => setState(() => _saveLoginInfo = v),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestMenu(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: const Color(0xFF252632),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Remix.user_3_line, size: 32, color: Colors.white38),
          const SizedBox(height: 8),
          const Text(
            '登录后体验更多',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          const Text(
            '查看喜欢、收藏和历史记录',
            style: TextStyle(color: Colors.white38, fontSize: 11),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Close the menu before showing the login dialog
                Navigator.of(context, rootNavigator: true).maybePop();
                DesktopLoginDialog.show(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lightSecondary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                '立即登录',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF252632),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text(
          '退出登录',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        content: Text(
          '确定要退出登录吗？',
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              '取消',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop(true);
              authBloc.add(const AuthEvent.logoutRequested());
            },
            child: const Text('退出', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white10,
                backgroundImage:
                    widget.user?.avatar != null &&
                        widget.user!.avatar!.isNotEmpty
                    ? NetworkImage(widget.user!.avatar!)
                    : null,
                child:
                    widget.user?.avatar == null || widget.user!.avatar!.isEmpty
                    ? const Icon(
                        Remix.user_3_line,
                        size: 24,
                        color: Colors.white70,
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.user?.nickname ?? '未登录',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.user != null ? '查看个人主页' : '登录后即可观看喜欢、收藏作品',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Remix.arrow_right_s_line,
                color: Colors.white24,
                size: 20,
              ),
            ],
          ),
          if (widget.user != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                _buildStat('关注', widget.user!.followCount.toString()),
                const SizedBox(width: 24),
                _buildStat('粉丝', widget.user!.followerCount.toString()),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuSection(List<_MenuItem> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: items
            .map(
              (item) => Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => item.onTap?.call(context),
                  hoverColor: Colors.white.withValues(alpha: 0.05),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          item.icon,
                          color: item.iconColor ?? Colors.white70,
                          size: 18,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            item.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (item.count != null)
                          Text(
                            item.count!,
                            style: const TextStyle(
                              color: Colors.white24,
                              fontSize: 11,
                            ),
                          ),
                        const SizedBox(width: 4),
                        const Icon(
                          Remix.arrow_right_s_line,
                          color: Colors.white10,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final Color? iconColor;
  final String? count;
  final Function(BuildContext)? onTap;

  _MenuItem(this.icon, this.label, {this.iconColor, this.count, this.onTap});
}
