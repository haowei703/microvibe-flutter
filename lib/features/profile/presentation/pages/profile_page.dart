import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:microvibe/shared/widgets/text/mention_text.dart';
import 'package:remixicon/remixicon.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_video_feed_blocs.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/features/auth/presentation/widgets/desktop_login_dialog.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';

class ProfilePage extends StatelessWidget {
  final int? userId;
  const ProfilePage({super.key, this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final isAuthLoading = authState.maybeWhen(
          initial: () => true,
          loading: () => true,
          orElse: () => false,
        );
        if (isAuthLoading && userId == null) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final finalUserId =
            userId ??
            authState.maybeWhen(authenticated: (u) => u.id, orElse: () => null);

        if (finalUserId == null) {
          return _buildGuestView(context);
        }

        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) {
                final bloc = getIt<ProfileBloc>();
                authState.maybeWhen(
                  authenticated: (user) {
                    if (userId == null || userId == user.id) {
                      bloc.add(ProfileEvent.loadProfileWithUser(user: user));
                    } else {
                      bloc.add(ProfileEvent.loadProfile(userId: finalUserId));
                    }
                  },
                  orElse: () {
                    bloc.add(ProfileEvent.loadProfile(userId: finalUserId));
                  },
                );
                return bloc;
              },
            ),
            // 作品 tab 的 VideoFeedBloc
            BlocProvider<ProfileMeVideoFeedBloc>(
              create: (context) => getIt<ProfileMeVideoFeedBloc>()
                ..feedType = VideoFeedType.me
                ..add(
                  VideoFeedEvent.loadVideos(
                    refreshType: RefreshType.full,
                    type: VideoFeedType.me,
                    userId: (userId == null) ? 0 : finalUserId,
                  ),
                ),
            ),
            // 收藏 tab 的 VideoFeedBloc
            BlocProvider<ProfileFavoritesVideoFeedBloc>(
              create: (context) => getIt<ProfileFavoritesVideoFeedBloc>()
                ..feedType = VideoFeedType.favorites,
            ),
            // 喜欢 tab 的 VideoFeedBloc
            BlocProvider<ProfileLikesVideoFeedBloc>(
              create: (context) => getIt<ProfileLikesVideoFeedBloc>()
                ..feedType = VideoFeedType.likes,
            ),
          ],
          child: _ProfileView(userId: userId),
        );
      },
    );
  }

  static Widget _buildGuestView(BuildContext context) {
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
                  Remix.user_3_line,
                  size: isDesktop ? 64 : 80.sp,
                  color: Colors.black,
                ),
                SizedBox(height: isDesktop ? 20 : 24.h),
                Text(
                  '登录后查看个人主页',
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.black),
                ),
                SizedBox(height: isDesktop ? 10 : 12.h),
                Text(
                  '记录生活，分享快乐',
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

class _ProfileView extends StatefulWidget {
  final int? userId;
  const _ProfileView({this.userId});

  @override
  State<_ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<_ProfileView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  StreamSubscription? _actionSubscription;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _subscribeToActionBus();
  }

  void _subscribeToActionBus() {
    final bus = getIt<VideoActionBus>();
    _actionSubscription = bus.signals.listen((signal) {
      if (!mounted) return;
      final profileState = context.read<ProfileBloc>().state;
      final userId = profileState.user?.id ?? 0;
      if (userId == 0) return;

      if (signal is LikeSignal) {
        // 点赞/取消点赞 → 静默刷新"喜欢"tab
        _silentRefreshTab(2, VideoFeedType.likes, userId);
      } else if (signal is FavoriteSignal) {
        // 收藏/取消收藏 → 静默刷新"收藏"tab
        _silentRefreshTab(1, VideoFeedType.favorites, userId);
      } else if (signal is RefreshFeedSignal &&
          signal.type == VideoFeedType.me) {
        // 发布新作品 → 静默刷新"作品"tab（传 0 走 /me 接口）
        _silentRefreshTab(
          0,
          VideoFeedType.me,
          widget.userId == null ? 0 : userId,
        );
      }
    });
  }

  void _silentRefreshTab(int index, VideoFeedType type, int userId) {
    final bloc = _getBlocForTab(context, index);
    final hasData = bloc.state.items?.isNotEmpty ?? false;
    if (!hasData) return; // 无数据时不触发静默刷新，避免干扰正常加载流程
    bloc.add(
      VideoFeedEvent.loadVideos(
        refreshType: RefreshType.silent,
        type: type,
        userId: userId,
      ),
    );
  }

  @override
  void dispose() {
    _actionSubscription?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  /// 根据 tab index 获取对应的 VideoFeedBloc
  VideoFeedBloc _getBlocForTab(BuildContext context, int index) {
    return switch (index) {
      0 => context.read<ProfileMeVideoFeedBloc>(),
      1 => context.read<ProfileFavoritesVideoFeedBloc>(),
      2 => context.read<ProfileLikesVideoFeedBloc>(),
      _ => context.read<ProfileMeVideoFeedBloc>(),
    };
  }

  /// 处理 tab 切换：乐观 UI 策略
  void _handleTabSwitch(int index, int userId) {
    final type = switch (index) {
      0 => VideoFeedType.me,
      1 => VideoFeedType.favorites,
      2 => VideoFeedType.likes,
      _ => VideoFeedType.me,
    };

    context.read<ProfileBloc>().add(ProfileEvent.tabChanged(index));

    final bloc = _getBlocForTab(context, index);
    // 从未加载过（初始状态：pages 为空且不在 loading）
    final neverLoaded =
        (bloc.state.pages == null || bloc.state.pages!.isEmpty) &&
        !bloc.state.isLoading;
    final hasData = bloc.state.items?.isNotEmpty ?? false;

    if (hasData) {
      // 有缓存数据：延迟 300ms 后台静默刷新
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted && _tabController.index == index) {
          bloc.add(
            VideoFeedEvent.loadVideos(
              refreshType: RefreshType.silent,
              type: type,
              userId: userId,
            ),
          );
        }
      });
    } else if (neverLoaded) {
      // 从未加载过：触发全量加载
      bloc.add(
        VideoFeedEvent.loadVideos(
          refreshType: RefreshType.full,
          type: type,
          userId: userId,
        ),
      );
    } else {
      // 加载过但数据为空（如收藏/喜欢列表为空）：静默刷新检查是否有新数据
      bloc.add(
        VideoFeedEvent.loadVideos(
          refreshType: RefreshType.silent,
          type: type,
          userId: userId,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      endDrawer: _buildSettingsDrawer(context),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state.status == ProfileStatus.loading && state.user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = state.user;
          if (user == null) return const SizedBox.shrink();

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Immersive Blurred Header
              SliverAppBar(
                expandedHeight: 280.h,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Remix.qr_code_line, color: Colors.black),
                  onPressed: () {},
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Remix.search_line, color: Colors.black),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Remix.menu_line, color: Colors.black),
                    onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [StretchMode.zoomBackground],
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (user.backgroundImage?.isNotEmpty == true)
                        ImageUtils.networkImage(
                          user.backgroundImage!,
                          fit: BoxFit.cover,
                        )
                      else
                        ImageUtils.networkImage(
                          user.avatar ?? '',
                          fit: BoxFit.cover,
                        ),
                      if (user.backgroundImage?.isNotEmpty == true)
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.3),
                                Colors.black.withValues(alpha: 0.5),
                              ],
                            ),
                          ),
                        ),
                      // Profile Identity in Header
                      Positioned(
                        left: 20.w,
                        bottom: 20.h,
                        right: 20.w,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            BlocBuilder<AuthBloc, AuthState>(
                              builder: (context, authState) {
                                final isMe = authState.maybeWhen(
                                  authenticated: (me) => me.id == user.id,
                                  orElse: () => false,
                                );

                                return UserAvatar(
                                  avatarUrl: user.avatar,
                                  size: 120.rR,
                                  borderColor: Colors.white,
                                  borderWidth: 2.w,
                                  onTap: isMe
                                      ? () => context.read<ProfileBloc>().add(
                                          const ProfileEvent.updateAvatar(),
                                        )
                                      : null,
                                );
                              },
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    user.nickname ?? '用户',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    '账号: ${user.username}',
                                    style: TextStyle(
                                      color: Colors.white54,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bio & Stats Info
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _StatItem(count: '${user.likesCount}', label: '获赞'),
                          SizedBox(width: 24.w),
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(
                                RoutePaths.followList.name,
                                pathParameters: {'userId': user.id.toString()},
                                queryParameters: {
                                  'tab': '0',
                                  'nickname': user.nickname ?? '用户',
                                },
                              );
                            },
                            child: _StatItem(
                              count: '${user.followCount}',
                              label: '关注',
                            ),
                          ),
                          SizedBox(width: 24.w),
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(
                                RoutePaths.followList.name,
                                pathParameters: {'userId': user.id.toString()},
                                queryParameters: {
                                  'tab': '1',
                                  'nickname': user.nickname ?? '用户',
                                },
                              );
                            },
                            child: _StatItem(
                              count: '${user.followerCount}',
                              label: '粉丝',
                            ),
                          ),
                          SizedBox(width: 64.w),
                          Expanded(
                            child: _ProfileButton(
                              text: '编辑资料',
                              onTap: () async {
                                final modified = await context.push<bool>(
                                  RoutePaths.editProfile.path,
                                );
                                if (modified == true && context.mounted) {
                                  // 用 AuthBloc 中已更新的最新用户数据同步本页 ProfileBloc
                                  final authState = context
                                      .read<AuthBloc>()
                                      .state;
                                  authState.maybeWhen(
                                    authenticated: (u) {
                                      context.read<ProfileBloc>().add(
                                        ProfileEvent.loadProfileWithUser(
                                          user: u,
                                        ),
                                      );
                                    },
                                    orElse: () {},
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      if ((user.bio ?? '').isNotEmpty) ...[
                        MentionText(
                          text: user.bio!,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 13.sp,
                          ),
                        ),
                        SizedBox(height: 12.h),
                      ],
                      Row(
                        spacing: 8.w,
                        children: [
                          if (user.location != null &&
                              user.location!.isNotEmpty)
                            _TagChip(
                              label: user.location!,
                              icon: Remix.map_pin_2_fill,
                            ),
                          _TagChip(label: '射手座', icon: Remix.shining_2_fill),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      _buildUtilityNav(context),
                    ],
                  ),
                ),
              ),

              // Tabs
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  TabBar(
                    controller: _tabController,
                    onTap: (index) {
                      final effectiveUserId =
                          (index == 0 && widget.userId == null) ? 0 : user.id;
                      _handleTabSwitch(index, effectiveUserId);
                    },
                    indicatorColor: AppColors.black.withValues(alpha: 0.5),
                    indicatorWeight: 3,
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.black38,
                    tabs: const [
                      Tab(text: '作品'),
                      Tab(text: '收藏'),
                      Tab(text: '喜欢'),
                    ],
                  ),
                ),
              ),

              // Video Grid - 根据当前 tab 显示对应的 bloc 数据
              BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, profileState) {
                  final currentIndex = profileState.currentTabIndex;
                  final bloc = _getBlocForTab(context, currentIndex);
                  final type = switch (currentIndex) {
                    0 => VideoFeedType.me,
                    1 => VideoFeedType.favorites,
                    2 => VideoFeedType.likes,
                    _ => VideoFeedType.me,
                  };

                  return BlocBuilder<
                    VideoFeedBloc,
                    PagingState<int, VideoEntity>
                  >(
                    bloc: bloc,
                    builder: (context, pagingState) {
                      // 显示加载动画（仅在无数据且正在加载时）
                      if (pagingState.isLoading &&
                          (pagingState.items == null ||
                              pagingState.items!.isEmpty)) {
                        return SliverFillRemaining(
                          child: Center(child: LoadingAnimation()),
                        );
                      }

                      return PagedSliverGrid<int, VideoEntity>(
                        state: pagingState,
                        fetchNextPage: () {
                          bloc.add(
                            VideoFeedEvent.loadVideos(
                              type: type,
                              userId:
                                  (currentIndex == 0 && widget.userId == null)
                                  ? 0
                                  : user.id,
                            ),
                          );
                        },
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 1,
                              mainAxisSpacing: 1,
                              childAspectRatio: 3 / 4,
                            ),
                        builderDelegate: PagedChildBuilderDelegate<VideoEntity>(
                          firstPageProgressIndicatorBuilder: (_) =>
                              const Center(child: LoadingAnimation()),
                          newPageProgressIndicatorBuilder: (_) =>
                              const Center(child: LoadingAnimation()),
                          itemBuilder: (context, video, index) {
                            return GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                  RoutePaths.videoDetail.name,
                                  extra: {'bloc': bloc, 'index': index},
                                );
                              },
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  ImageUtils.networkImage(
                                    video.coverUrl,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    left: 6.w,
                                    bottom: 6.h,
                                    child: Row(
                                      children: [
                                        if (currentIndex == 0) ...[
                                          // 作品 tab：显示播放量
                                          Icon(
                                            Icons.play_arrow,
                                            color: Colors.white,
                                            size: 14.sp,
                                          ),
                                          Text(
                                            '${video.playCount}',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ] else if (currentIndex == 1) ...[
                                          // 收藏 tab：显示黄色五角星
                                          Icon(
                                            video.isFavorited
                                                ? Icons.star
                                                : Icons.star_border,
                                            color: video.isFavorited
                                                ? Colors.amber
                                                : Colors.white,
                                            size: 14.sp,
                                          ),
                                          SizedBox(width: 2.w),
                                          Text(
                                            '${video.favoriteCount}',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ] else ...[
                                          // 喜欢 tab：显示红色爱心
                                          Icon(
                                            video.isLiked
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: video.isLiked
                                                ? Colors.red
                                                : Colors.white,
                                            size: 14.sp,
                                          ),
                                          SizedBox(width: 2.w),
                                          Text(
                                            '${video.likeCount}',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          noItemsFoundIndicatorBuilder: (_) => Container(
                            padding: EdgeInsets.only(top: 100.h),
                            child: Center(
                              child: Text(
                                '暂无内容',
                                style: TextStyle(color: Colors.black38),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildUtilityNav(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavIconItem(
            icon: Remix.history_line,
            label: '看过的',
            onTap: () => context.push(RoutePaths.history.path),
          ),
          _NavIconItem(
            icon: Remix.shopping_bag_3_line,
            label: '小店',
            onTap: () {},
          ),
          _NavIconItem(
            icon: Remix.heart_3_line,
            label: '赞过的',
            onTap: () {
              _tabController.animateTo(2);
              context.read<ProfileBloc>().add(const ProfileEvent.tabChanged(2));
            },
          ),
          _NavIconItem(
            icon: Remix.download_2_line,
            label: '离线模式',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Remix.settings_3_line, color: Colors.black),
              title: const Text('设置', style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.of(context).pop();
                context.push(RoutePaths.settings.path);
              },
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.all(20.w),
              child: ElevatedButton(
                onPressed: () => context.read<AuthBloc>().add(
                  const AuthEvent.logoutRequested(),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white12,
                  minimumSize: Size(double.infinity, 44.h),
                ),
                child: const Text(
                  '退出登录',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String count;
  final String label;
  const _StatItem({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.black54, fontSize: 12.sp),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _TagChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 10.sp, color: Colors.black54),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(color: Colors.black54, fontSize: 10.sp),
          ),
        ],
      ),
    );
  }
}

class _NavIconItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _NavIconItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.black, size: 22.sp),
          SizedBox(height: 6.h),
          Text(
            label,
            style: TextStyle(color: Colors.black54, fontSize: 11.sp),
          ),
        ],
      ),
    );
  }
}

class _ProfileButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _ProfileButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(4.r),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.black.withValues(alpha: 0.8),
            fontWeight: FontWeight.bold,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _SliverAppBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}
