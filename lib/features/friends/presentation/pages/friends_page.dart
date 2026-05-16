import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:remixicon/remixicon.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/auth/presentation/widgets/desktop_login_dialog.dart';
import 'package:microvibe/features/video/presentation/pages/video_feed_page.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class FriendsPage extends StatelessWidget {
  const FriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          initial: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          authenticated: (_) => const _FriendsFeedWithRefresh(),
          orElse: () => _buildGuestView(context),
        );
      },
    );
  }

  Widget _buildGuestView(BuildContext context) {
    final isDesktop = PlatformUtils.isDesktop || PlatformUtils.isWeb;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: EdgeInsets.all(isDesktop ? 32.0 : 32.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Remix.group_line,
                  size: isDesktop ? 64 : 80.sp,
                  color: Colors.white,
                ),
                SizedBox(height: isDesktop ? 20 : 24.h),
                Text(
                  '登录后查看朋友动态',
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.white),
                ),
                SizedBox(height: isDesktop ? 10 : 12.h),
                Text(
                  '关注朋友并发现有趣的内容',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.white60,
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

class _FriendsFeedWithRefresh extends StatefulWidget {
  const _FriendsFeedWithRefresh();

  @override
  State<_FriendsFeedWithRefresh> createState() =>
      _FriendsFeedWithRefreshState();
}

class _FriendsFeedWithRefreshState extends State<_FriendsFeedWithRefresh> {
  late final RefreshController _refreshController;
  StreamSubscription? _refreshSubscription;

  @override
  void initState() {
    super.initState();
    _refreshController = RefreshController();
    _refreshSubscription = getIt<VideoActionBus>().signals.listen((signal) {
      if (signal is RefreshFinishedSignal) {
        _refreshController.refreshCompleted();
      }
    });
  }

  @override
  void dispose() {
    _refreshSubscription?.cancel();
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VideoFeedPage(
      type: VideoFeedType.friends,
      refreshController: _refreshController,
      onRefresh: () {
        getIt<VideoActionBus>().fire(RefreshFeedSignal(VideoFeedType.friends));
      },
    );
  }
}
