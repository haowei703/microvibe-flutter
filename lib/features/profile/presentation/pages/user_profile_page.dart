import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/message/domain/usecases/create_or_get_conversation.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:microvibe/features/profile/presentation/bloc/user_profile_video_feed_blocs.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';
import 'package:microvibe/features/profile/presentation/widgets/user_action_bottom_sheet.dart';
import 'package:microvibe/features/social/domain/usecases/block_user_usecase.dart';
import 'package:microvibe/shared/widgets/text/mention_text.dart';
import 'package:remixicon/remixicon.dart';

class UserProfilePage extends StatelessWidget {
  final int userId;

  const UserProfilePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<ProfileBloc>()
                ..add(ProfileEvent.loadProfile(userId: userId)),
        ),
        BlocProvider<UserProfileMeVideoFeedBloc>(
          create: (context) => getIt<UserProfileMeVideoFeedBloc>()
            ..feedType = VideoFeedType.me
            ..add(
              VideoFeedEvent.loadVideos(
                refreshType: RefreshType.full,
                type: VideoFeedType.me,
                userId: userId,
              ),
            ),
        ),
        BlocProvider<UserProfileFavoritesVideoFeedBloc>(
          create: (context) => getIt<UserProfileFavoritesVideoFeedBloc>()
            ..feedType = VideoFeedType.favorites,
        ),
        BlocProvider<UserProfileLikesVideoFeedBloc>(
          create: (context) => getIt<UserProfileLikesVideoFeedBloc>()
            ..feedType = VideoFeedType.likes,
        ),
      ],
      child: _UserProfileView(userId: userId),
    );
  }
}

class _UserProfileView extends StatefulWidget {
  final int userId;
  const _UserProfileView({required this.userId});

  @override
  State<_UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<_UserProfileView>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final Set<int> _loadedTabs = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadedTabs.add(0); // 作品 tab 在 BlocProvider 中已预加载
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  VideoFeedBloc _getBlocForTab(BuildContext context, int index) {
    return switch (index) {
      0 => context.read<UserProfileMeVideoFeedBloc>(),
      1 => context.read<UserProfileFavoritesVideoFeedBloc>(),
      2 => context.read<UserProfileLikesVideoFeedBloc>(),
      _ => context.read<UserProfileMeVideoFeedBloc>(),
    };
  }

  void _handleTabSwitch(int index, UserEntity user) {
    final type = switch (index) {
      0 => VideoFeedType.me,
      1 => VideoFeedType.favorites,
      2 => VideoFeedType.likes,
      _ => VideoFeedType.me,
    };

    context.read<ProfileBloc>().add(ProfileEvent.tabChanged(index));

    final bloc = _getBlocForTab(context, index);
    final neverLoaded =
        (bloc.state.pages == null || bloc.state.pages!.isEmpty) &&
        !bloc.state.isLoading;
    final hasData = bloc.state.items?.isNotEmpty ?? false;

    if (!_loadedTabs.contains(index)) {
      _loadedTabs.add(index);
    }

    if (hasData) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted && _tabController.index == index) {
          bloc.add(
            VideoFeedEvent.loadVideos(
              refreshType: RefreshType.silent,
              type: type,
              userId: widget.userId,
            ),
          );
        }
      });
    } else if (neverLoaded) {
      bloc.add(
        VideoFeedEvent.loadVideos(
          refreshType: RefreshType.full,
          type: type,
          userId: widget.userId,
        ),
      );
    } else {
      bloc.add(
        VideoFeedEvent.loadVideos(
          refreshType: RefreshType.silent,
          type: type,
          userId: widget.userId,
        ),
      );
    }
  }

  void _showActionBottomSheet(BuildContext context, UserEntity user) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => UserActionBottomSheet(
        userId: user.id,
        username: user.username,
        onBlock: () async {
          final result = await getIt<BlockUserUseCase>()(
            BlockUserParams(userId: user.id),
          ).run();

          result.fold(
            (failure) {
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(failure.message)));
              }
            },
            (_) {
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('已拉黑该用户')));
                context.pop();
              }
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state.status == ProfileStatus.loading && state.user == null) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == ProfileStatus.failure) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              leading: IconButton(
                icon: const Icon(Remix.arrow_left_line, color: Colors.black),
                onPressed: () => context.pop(),
              ),
            ),
            body: Center(
              child: Text(
                state.errorMessage ?? '加载失败',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          );
        }

        final user = state.user;
        if (user == null) return const SizedBox.shrink();

        // 根据隐私设置决定 tab 数量
        final tabs = _buildTabs(user);

        // 如果 tab 数量变化，重建 TabController
        if (_tabController.length != tabs.length) {
          _tabController.dispose();
          _tabController = TabController(length: tabs.length, vsync: this);
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // 沉浸式背景头部
              SliverAppBar(
                expandedHeight: 260.h,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Remix.arrow_left_line, color: Colors.black),
                  onPressed: () => context.pop(),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Remix.more_2_line, color: Colors.black),
                    onPressed: () => _showActionBottomSheet(context, user),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [
                    StretchMode.zoomBackground,
                    StretchMode.blurBackground,
                  ],
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // 背景图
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
                      // 背景图模糊遮罩（仅有背景图时）
                      if (user.backgroundImage?.isNotEmpty == true)
                        ClipRRect(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                            child: Container(
                              color: Colors.black.withValues(alpha: 0.4),
                            ),
                          ),
                        ),
                      // 渐变遮罩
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
                      // 头像 + 昵称
                      Positioned(
                        left: 20.w,
                        bottom: 20.h,
                        right: 20.w,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2.w,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: UserAvatar(
                                avatarUrl: user.avatar,
                                size: 80,
                              ),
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
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    '账号：${user.username}',
                                    style: TextStyle(
                                      color: Colors.white70,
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

              // 统计 + 简介 + 操作按钮
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 统计数据
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (!user.showFollowing) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('由于对方隐私设置，关注列表不可见'),
                                  ),
                                );
                                return;
                              }
                              context.push(
                                '/user/${user.id}/follow?tab=0&nickname=${Uri.encodeComponent(user.nickname ?? '用户')}',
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
                              if (!user.showFollowers) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('由于对方隐私设置，粉丝列表不可见'),
                                  ),
                                );
                                return;
                              }
                              context.push(
                                '/user/${user.id}/follow?tab=1&nickname=${Uri.encodeComponent(user.nickname ?? '用户')}',
                              );
                            },
                            child: _StatItem(
                              count: '${user.followerCount}',
                              label: '粉丝',
                            ),
                          ),
                          SizedBox(width: 24.w),
                          _StatItem(count: '${user.likesCount}', label: '获赞'),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // 简介
                      if (user.bio?.isNotEmpty == true)
                        MentionText(
                          text: user.bio!,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 13.sp,
                          ),
                        ),
                      SizedBox(height: 20.h),
                      // 关注 / 私信按钮
                      _buildActionButtons(context, user),
                      SizedBox(height: 12.h),
                    ],
                  ),
                ),
              ),

              // Tab 栏
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverTabBarDelegate(
                  TabBar(
                    controller: _tabController,
                    onTap: (index) => _handleTabSwitch(index, user),
                    indicatorColor: AppColors.black.withValues(alpha: 0.5),
                    indicatorWeight: 3,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.black38,
                    tabs: tabs,
                  ),
                ),
              ),

              // 视频网格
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
                              userId: widget.userId,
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
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          noItemsFoundIndicatorBuilder: (_) => Container(
                            padding: EdgeInsets.only(top: 80.h),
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
          ),
        );
      },
    );
  }

  List<Tab> _buildTabs(UserEntity user) {
    return [
      const Tab(text: '作品'),
      if (user.showFavorites) const Tab(text: '收藏'),
      if (user.showLikes) const Tab(text: '喜欢'),
    ];
  }

  Widget _buildActionButtons(BuildContext context, UserEntity user) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              final isFollowed = state.user?.isFollowed ?? false;
              return ElevatedButton(
                onPressed: () {
                  context.read<ProfileBloc>().add(
                    ProfileEvent.toggleFollow(
                      isFollow: !isFollowed,
                      userId: user.id,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFollowed
                      ? Colors.grey.shade100
                      : AppColors.secondary,
                  foregroundColor: isFollowed ? Colors.black87 : Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                ),
                child: Text(
                  isFollowed ? '已关注' : '关注',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: OutlinedButton(
            onPressed: () async {
              // 先获取conversationId
              final createOrGetConversation =
                  getIt<CreateOrGetConversationUseCase>();
              final result = await createOrGetConversation(user.id).run();

              result.fold(
                (failure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('无法创建会话: ${failure.message}')),
                  );
                },
                (conversation) {
                  context.pushNamed(
                    RoutePaths.chat.name,
                    pathParameters: {
                      'conversationId': conversation.id.toString(),
                    },
                    queryParameters: {'username': user.username},
                  );
                },
              );
            },
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.grey.shade300),
              backgroundColor: Colors.grey.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 10.h),
            ),
            child: Icon(
              Remix.message_3_line,
              size: 20.sp,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Colors.grey.shade300),
            backgroundColor: Colors.grey.shade100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            minimumSize: Size.zero,
          ),
          child: Icon(Remix.more_2_fill, size: 20.sp, color: Colors.black87),
        ),
      ],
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

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _SliverTabBarDelegate(this.tabBar);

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
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) => false;
}
