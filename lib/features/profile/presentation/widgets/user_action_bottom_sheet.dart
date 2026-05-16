import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/message/domain/usecases/create_or_get_conversation.dart';
import 'package:remixicon/remixicon.dart';

class UserActionBottomSheet extends StatelessWidget {
  final int userId;
  final String username;
  final VoidCallback onBlock;

  const UserActionBottomSheet({
    super.key,
    required this.userId,
    required this.username,
    required this.onBlock,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 顶部指示条
            Container(
              margin: EdgeInsets.only(top: 8.h),
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.2)
                    : Colors.black.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 20.h),
            // 操作按钮行
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ActionButton(
                    icon: Remix.message_3_line,
                    label: '发私信',
                    onTap: () async {
                      context.pop();
                      // 先获取conversationId
                      final createOrGetConversation =
                          getIt<CreateOrGetConversationUseCase>();
                      final result = await createOrGetConversation(
                        userId,
                      ).run();

                      result.fold(
                        (failure) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('无法创建会话: ${failure.message}'),
                            ),
                          );
                        },
                        (conversation) {
                          context.pushNamed(
                            RoutePaths.chat.name,
                            pathParameters: {
                              'conversationId': conversation.id.toString(),
                            },
                            queryParameters: {'username': username},
                          );
                        },
                      );
                    },
                  ),
                  _ActionButton(
                    icon: Remix.forbid_line,
                    label: '拉黑',
                    onTap: () {
                      context.pop();
                      _showBlockConfirmDialog(context, onBlock);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  void _showBlockConfirmDialog(BuildContext context, VoidCallback onConfirm) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        title: Text(
          '确认拉黑',
          style: TextStyle(color: isDark ? AppColors.white : AppColors.black),
        ),
        content: Text(
          '拉黑后，对方将无法查看你的主页、给你发私信或评论你的视频',
          style: TextStyle(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.7)
                : AppColors.black.withValues(alpha: 0.7),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              '取消',
              style: TextStyle(
                color: isDark
                    ? AppColors.white.withValues(alpha: 0.6)
                    : AppColors.black.withValues(alpha: 0.6),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              onConfirm();
            },
            child: const Text(
              '确认',
              style: TextStyle(color: AppColors.lightSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 24.sp,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: isDark
                  ? AppColors.white.withValues(alpha: 0.8)
                  : AppColors.black.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
