import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/presentation/bloc/search_bloc.dart';
import 'package:microvibe/features/search/presentation/bloc/user_search_bloc.dart';
import 'package:microvibe/features/social/domain/usecases/follow_user_usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:microvibe/shared/widgets/loaders/refresh_header.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:remixicon/remixicon.dart';
import 'package:microvibe/features/search/domain/entities/search_response_entity.dart';

class SearchResultsPage extends StatelessWidget {
  final String keyword;

  const SearchResultsPage({super.key, required this.keyword});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<SearchBloc>()
                ..add(SearchEvent.searchAll(keyword: keyword, page: 1)),
        ),
        BlocProvider(create: (_) => getIt<UserSearchBloc>()),
      ],
      child: _SearchResultsView(keyword: keyword),
    );
  }
}

class _SearchResultsView extends StatefulWidget {
  final String keyword;
  const _SearchResultsView({required this.keyword});

  @override
  State<_SearchResultsView> createState() => _SearchResultsViewState();
}

class _SearchResultsViewState extends State<_SearchResultsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<int> _loadedTabs = {0};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabSwitch(int index) {
    if (_loadedTabs.contains(index)) return;
    _loadedTabs.add(index);

    if (index == 1) {
      context.read<SearchBloc>().add(
        SearchEvent.searchVideos(keyword: widget.keyword, page: 1),
      );
    } else if (index == 2) {
      context.read<UserSearchBloc>().add(
        UserSearchEvent.search(keyword: widget.keyword),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark
        ? AppColors.darkBackground
        : AppColors.lightBackground;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Remix.arrow_left_line,
            color: isDark ? AppColors.white : AppColors.black,
          ),
          onPressed: () => context.pop(),
        ),
        title: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            height: 36.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(18.r),
            ),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  size: 16.sp,
                  color: isDark
                      ? AppColors.white.withValues(alpha: 0.5)
                      : AppColors.black.withValues(alpha: 0.4),
                ),
                SizedBox(width: 6.w),
                Text(
                  widget.keyword,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isDark ? AppColors.white : AppColors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          onTap: _handleTabSwitch,
          indicatorColor: AppColors.lightSecondary,
          indicatorWeight: 2,
          labelColor: isDark ? AppColors.white : AppColors.black,
          unselectedLabelColor: isDark
              ? AppColors.white.withValues(alpha: 0.4)
              : AppColors.black.withValues(alpha: 0.4),
          labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          unselectedLabelStyle: TextStyle(fontSize: 14.sp),
          tabs: const [
            Tab(text: '综合'),
            Tab(text: '视频'),
            Tab(text: '用户'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ComprehensiveTab(keyword: widget.keyword),
          _VideosTab(keyword: widget.keyword),
          _UsersTab(keyword: widget.keyword),
        ],
      ),
    );
  }
}

// 综合 Tab
class _ComprehensiveTab extends StatefulWidget {
  final String keyword;
  const _ComprehensiveTab({required this.keyword});

  @override
  State<_ComprehensiveTab> createState() => _ComprehensiveTabState();
}

class _ComprehensiveTabState extends State<_ComprehensiveTab>
    with AutomaticKeepAliveClientMixin {
  late RefreshController _refreshController;

  @override
  void initState() {
    super.initState();
    _refreshController = RefreshController();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocListener<SearchBloc, SearchState>(
      listenWhen: (prev, curr) => prev.isLoading && !curr.isLoading,
      listener: (context, state) {
        _refreshController.refreshCompleted();
      },
      child: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state.isLoading && state.searchResponse == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final response = state.searchResponse;
          if (response == null) {
            return Center(
              child: Text(
                '暂无结果',
                style: TextStyle(
                  color: isDark ? Colors.white60 : Colors.black54,
                ),
              ),
            );
          }

          final bestMatch = response.bestMatchUser;
          final videos = response.videos;

          return SmartRefresher(
            controller: _refreshController,
            header: const RefreshHeader(),
            onRefresh: () {
              context.read<SearchBloc>().add(
                SearchEvent.searchAll(keyword: widget.keyword, page: 1),
              );
            },
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // 1. 最佳匹配用户 (模仿图一)
                if (bestMatch != null) ...[
                  _BestMatchUserSection(bestMatch: bestMatch),
                  const Divider(height: 1, thickness: 0.5),
                ],

                // 2. 视频列表 (改为双列瀑布流效果)
                if (videos.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                    child: Text(
                      '视频',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.white : AppColors.black,
                      ),
                    ),
                  ),
                  MasonryGridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    crossAxisCount: 2,
                    mainAxisSpacing: 10.h,
                    crossAxisSpacing: 10.w,
                    itemCount: videos.length,
                    itemBuilder: (context, index) => _VideoGridCard(
                      video: videos[index],
                      index: index,
                      keyword: widget.keyword,
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

// 视频 Tab
class _VideosTab extends StatefulWidget {
  final String keyword;
  const _VideosTab({required this.keyword});

  @override
  State<_VideosTab> createState() => _VideosTabState();
}

class _VideosTabState extends State<_VideosTab>
    with AutomaticKeepAliveClientMixin {
  late RefreshController _refreshController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _refreshController = RefreshController();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final state = context.read<SearchBloc>().state;
      if (!state.isLoading && !state.hasReachedMaxVideos) {
        final currentPage = (state.videos.length / 20).ceil();
        context.read<SearchBloc>().add(
          SearchEvent.searchVideos(
            keyword: widget.keyword,
            page: currentPage + 1,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<SearchBloc, SearchState>(
      listenWhen: (prev, curr) => prev.isLoading && !curr.isLoading,
      listener: (context, state) {
        _refreshController.refreshCompleted();
      },
      child: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state.isLoading && state.videos.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.videos.isEmpty) {
            return const Center(
              child: Text('暂无视频', style: TextStyle(color: Colors.white60)),
            );
          }

          return SmartRefresher(
            controller: _refreshController,
            header: const RefreshHeader(),
            onRefresh: () {
              context.read<SearchBloc>().add(
                SearchEvent.searchVideos(keyword: widget.keyword, page: 1),
              );
            },
            child: MasonryGridView.count(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              crossAxisCount: 2,
              mainAxisSpacing: 10.h,
              crossAxisSpacing: 10.w,
              itemCount: state.videos.length + (state.isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= state.videos.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                }
                return _VideoGridCard(
                  video: state.videos[index],
                  index: index,
                  keyword: widget.keyword,
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// 用户 Tab
class _UsersTab extends StatefulWidget {
  final String keyword;
  const _UsersTab({required this.keyword});

  @override
  State<_UsersTab> createState() => _UsersTabState();
}

class _UsersTabState extends State<_UsersTab>
    with AutomaticKeepAliveClientMixin {
  late RefreshController _refreshController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _refreshController = RefreshController();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final state = context.read<UserSearchBloc>().state;
      if (!state.isLoading && !state.hasReachedMax) {
        context.read<UserSearchBloc>().add(
          const UserSearchEvent.loadNextPage(),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<UserSearchBloc, UserSearchState>(
      listenWhen: (prev, curr) => prev.isLoading && !curr.isLoading,
      listener: (context, state) {
        _refreshController.refreshCompleted();
      },
      child: BlocBuilder<UserSearchBloc, UserSearchState>(
        builder: (context, state) {
          if (state.isLoading && state.users.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.users.isEmpty) {
            return const Center(
              child: Text('暂无用户', style: TextStyle(color: Colors.white60)),
            );
          }

          return SmartRefresher(
            controller: _refreshController,
            header: const RefreshHeader(),
            onRefresh: () {
              context.read<UserSearchBloc>().add(
                UserSearchEvent.search(keyword: widget.keyword),
              );
            },
            child: ListView.builder(
              controller: _scrollController,
              itemCount: state.users.length + (state.isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= state.users.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                }
                return _UserListItem(user: state.users[index]);
              },
            ),
          );
        },
      ),
    );
  }
}

// 用户卡片（带视频列表）
class _UserCardWithVideos extends StatefulWidget {
  final UserEntity user;
  const _UserCardWithVideos({required this.user});

  @override
  State<_UserCardWithVideos> createState() => _UserCardWithVideosState();
}

class _UserCardWithVideosState extends State<_UserCardWithVideos> {
  late bool _isFollowed;
  bool _isFollowLoading = false;
  late ScrollController _videoScrollController;
  Player? _player;
  VideoController? _videoController;
  int _playingIndex = 0;
  StreamSubscription<VideoActionSignal>? _followSub;

  static const double _videoItemWidth = 120;
  static const double _videoItemGap = 6;

  @override
  void initState() {
    super.initState();
    _isFollowed = widget.user.isFollowed;
    _videoScrollController = ScrollController()..addListener(_onVideoScroll);
    if (widget.user.videos.isNotEmpty) {
      _player = Player();
      _videoController = VideoController(_player!);
      _playVideo(0);
    }
    _followSub = getIt<VideoActionBus>().signals.listen((signal) {
      if (signal is FollowSignal &&
          signal.userId == widget.user.id &&
          mounted) {
        setState(() => _isFollowed = signal.isFollowing);
      }
    });
  }

  void _playVideo(int index) {
    final videos = widget.user.videos;
    if (index < 0 || index >= videos.length) return;
    _player!.open(Media(videos[index].videoUrl));
    if (mounted) setState(() => _playingIndex = index);
  }

  void _onVideoScroll() {
    final itemWidth = _videoItemWidth + _videoItemGap;
    final newIndex = (_videoScrollController.offset / itemWidth).round();
    if (newIndex != _playingIndex) {
      _playVideo(newIndex);
    }
  }

  Future<void> _toggleFollow() async {
    if (_isFollowLoading) return;
    setState(() {
      _isFollowed = !_isFollowed;
      _isFollowLoading = true;
    });
    final result = await getIt<FollowUserUseCase>()(
      FollowUserParams(userId: widget.user.id, isFollow: _isFollowed),
    ).run();
    result.fold(
      (failure) {
        if (mounted) {
          setState(() {
            _isFollowed = !_isFollowed;
            _isFollowLoading = false;
          });
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message)));
        }
      },
      (_) {
        if (mounted) {
          setState(() => _isFollowLoading = false);
          getIt<VideoActionBus>().fire(
            FollowSignal(userId: widget.user.id, isFollowing: _isFollowed),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _followSub?.cancel();
    _videoScrollController.dispose();
    _player?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.darkSurface : Colors.white;
    final user = widget.user;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: InkWell(
        onTap: () => context.push('/user/${user.id}'),
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 用户信息行
              Row(
                children: [
                  UserAvatar(avatarUrl: user.avatar, size: 44.w),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.nickname ?? user.username,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.white : AppColors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          '粉丝 ${_formatCount(user.followerCount)}  账号：${user.username}',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: isDark
                                ? AppColors.white.withValues(alpha: 0.5)
                                : AppColors.black.withValues(alpha: 0.5),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: _toggleFollow,
                    child: _isFollowLoading
                        ? SizedBox(
                            width: 60.w,
                            height: 28.h,
                            child: const Center(
                              child: SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          )
                        : Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 5.h,
                            ),
                            decoration: BoxDecoration(
                              color: _isFollowed
                                  ? Colors.transparent
                                  : AppColors.lightSecondary,
                              border: _isFollowed
                                  ? Border.all(
                                      color: isDark
                                          ? AppColors.white.withValues(
                                              alpha: 0.2,
                                            )
                                          : AppColors.black.withValues(
                                              alpha: 0.15,
                                            ),
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              _isFollowed ? '已关注' : '关注',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: _isFollowed
                                    ? (isDark
                                          ? AppColors.white.withValues(
                                              alpha: 0.6,
                                            )
                                          : AppColors.black.withValues(
                                              alpha: 0.6,
                                            ))
                                    : Colors.white,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
              // 视频列表
              if (user.videos.isNotEmpty) ...[
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Icon(
                      Remix.play_circle_line,
                      size: 13.sp,
                      color: isDark
                          ? AppColors.white.withValues(alpha: 0.5)
                          : AppColors.black.withValues(alpha: 0.4),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '最新作品',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isDark
                            ? AppColors.white.withValues(alpha: 0.5)
                            : AppColors.black.withValues(alpha: 0.4),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  height: 160.h,
                  child: ListView.separated(
                    controller: _videoScrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: user.videos.length,
                    separatorBuilder: (_, _) =>
                        SizedBox(width: _videoItemGap.w),
                    itemBuilder: (context, index) {
                      final video = user.videos[index];
                      final isPlaying = index == _playingIndex;
                      return GestureDetector(
                        onTap: () {
                          final bloc = getIt<VideoFeedBloc>()
                            ..feedType = VideoFeedType.detail
                            ..add(
                              VideoFeedEvent.loadVideos(
                                refreshType: RefreshType.full,
                                type: VideoFeedType.me,
                                userId: user.id,
                              ),
                            );
                          context.pushNamed(
                            RoutePaths.videoDetail.name,
                            extra: {'bloc': bloc, 'index': index},
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: SizedBox(
                            width: _videoItemWidth.w,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                if (isPlaying && _videoController != null)
                                  Video(
                                    controller: _videoController!,
                                    controls: NoVideoControls,
                                    fit: BoxFit.cover,
                                  )
                                else
                                  ImageUtils.networkImage(
                                    video.coverUrl,
                                    fit: BoxFit.cover,
                                  ),
                                // 点赞数
                                Positioned(
                                  bottom: 4.h,
                                  left: 4.w,
                                  child: Row(
                                    children: [
                                      Icon(
                                        Remix.heart_3_fill,
                                        size: 10.sp,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 2.w),
                                      Text(
                                        _formatCount(video.likeCount),
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          color: Colors.white,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black.withValues(
                                                alpha: 0.5,
                                              ),
                                              blurRadius: 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // 播放中指示
                                if (isPlaying)
                                  Positioned(
                                    top: 4.h,
                                    right: 4.w,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 4.w,
                                        vertical: 2.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          3.r,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Remix.volume_up_line,
                                            size: 9.sp,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 100000000) {
      return '${(count / 100000000).toStringAsFixed(1)}亿';
    }
    if (count >= 10000) {
      return '${(count / 10000).toStringAsFixed(1)}万';
    }
    return count.toString();
  }
}

// 用户列表项
class _UserListItem extends StatefulWidget {
  final UserEntity user;
  const _UserListItem({required this.user});

  @override
  State<_UserListItem> createState() => _UserListItemState();
}

class _UserListItemState extends State<_UserListItem> {
  late bool _isFollowed;
  bool _isLoading = false;
  StreamSubscription<VideoActionSignal>? _followSub;

  @override
  void initState() {
    super.initState();
    _isFollowed = widget.user.isFollowed;
    _followSub = getIt<VideoActionBus>().signals.listen((signal) {
      if (signal is FollowSignal &&
          signal.userId == widget.user.id &&
          mounted) {
        setState(() => _isFollowed = signal.isFollowing);
      }
    });
  }

  @override
  void dispose() {
    _followSub?.cancel();
    super.dispose();
  }

  Future<void> _toggleFollow() async {
    if (_isLoading) return;

    setState(() {
      _isFollowed = !_isFollowed;
      _isLoading = true;
    });

    final result = await getIt<FollowUserUseCase>()(
      FollowUserParams(userId: widget.user.id, isFollow: _isFollowed),
    ).run();

    result.fold(
      (failure) {
        if (mounted) {
          setState(() {
            _isFollowed = !_isFollowed;
            _isLoading = false;
          });
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message)));
        }
      },
      (_) {
        if (mounted) {
          setState(() => _isLoading = false);
          getIt<VideoActionBus>().fire(
            FollowSignal(userId: widget.user.id, isFollowing: _isFollowed),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        context.push('/user/${widget.user.id}');
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            UserAvatar(avatarUrl: widget.user.avatar, size: 48.w),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.user.nickname ?? widget.user.username,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.white : AppColors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '粉丝 ${widget.user.followerCount}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: isDark
                          ? AppColors.white.withValues(alpha: 0.5)
                          : AppColors.black.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            GestureDetector(
              onTap: _toggleFollow,
              child: _isLoading
                  ? SizedBox(
                      width: 60.w,
                      height: 28.h,
                      child: const Center(
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    )
                  : !_isFollowed
                  ? Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lightSecondary,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        '关注',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isDark
                              ? AppColors.white.withValues(alpha: 0.2)
                              : AppColors.black.withValues(alpha: 0.1),
                        ),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        '已关注',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: isDark
                              ? AppColors.white.withValues(alpha: 0.6)
                              : AppColors.black.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// 最佳匹配用户板块 (模仿图一)
class _BestMatchUserSection extends StatelessWidget {
  final UserWithVideosEntity bestMatch;
  const _BestMatchUserSection({required this.bestMatch});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = bestMatch.user;
    final videos = bestMatch.videos;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      color: isDark ? AppColors.darkSurface : Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '用户',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: isDark ? Colors.white60 : Colors.black54,
                ),
              ),
              const Spacer(),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              UserAvatar(avatarUrl: user.avatar, size: 64.w),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.nickname ?? user.username,
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.white : AppColors.black,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '粉丝：${_formatCount(user.followerCount)}  账号：${user.username}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isDark ? Colors.white54 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              _FollowButton(user: user),
            ],
          ),
          if (videos.isNotEmpty) ...[
            SizedBox(height: 16.h),
            SizedBox(
              height: 150.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: videos.length,
                separatorBuilder: (_, _) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  final video = videos[index];
                  return GestureDetector(
                    onTap: () {
                      final bloc = getIt<VideoFeedBloc>()
                        ..feedType = VideoFeedType.detail
                        ..add(
                          VideoFeedEvent.loadVideos(
                            refreshType: RefreshType.full,
                            type: VideoFeedType.me,
                            userId: user.id,
                          ),
                        );
                      context.pushNamed(
                        RoutePaths.videoDetail.name,
                        extra: {'bloc': bloc, 'index': index},
                      );
                    },
                    child: SizedBox(
                      width: 110.w,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            ImageUtils.networkImage(
                              video.coverUrl,
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              top: 6.h,
                              left: 6.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black38,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                                child: Text(
                                  '最新作品',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 8.sp,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 6.h,
                              left: 6.w,
                              child: Row(
                                children: [
                                  Icon(
                                    Remix.heart_fill,
                                    size: 10.sp,
                                    color: Colors.white,
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    _formatCount(video.likeCount),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 10000) return '${(count / 10000).toStringAsFixed(1)}万';
    return count.toString();
  }
}

class _FollowButton extends StatefulWidget {
  final UserEntity user;
  const _FollowButton({required this.user});

  @override
  State<_FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<_FollowButton> {
  late bool _isFollowed;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isFollowed = widget.user.isFollowed;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (_isLoading) return;
        setState(() => _isLoading = true);
        final result = await getIt<FollowUserUseCase>()(
          FollowUserParams(userId: widget.user.id, isFollow: !_isFollowed),
        ).run();
        result.fold(
          (failure) => null,
          (_) => setState(() => _isFollowed = !_isFollowed),
        );
        setState(() => _isLoading = false);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: _isFollowed ? Colors.transparent : AppColors.lightSecondary,
          borderRadius: BorderRadius.circular(18.r),
          border: _isFollowed ? Border.all(color: Colors.black12) : null,
        ),
        child: _isLoading
            ? SizedBox(
                width: 14.w,
                height: 14.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.grey,
                ),
              )
            : Text(
                _isFollowed ? '已关注' : '关注',
                style: TextStyle(
                  color: _isFollowed
                      ? (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white60
                            : Colors.black54)
                      : Colors.white,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
      ),
    );
  }
}

// 视频网格卡片 (双列流样式)
class _VideoGridCard extends StatelessWidget {
  final VideoEntity video;
  final int index;
  final String keyword;

  const _VideoGridCard({
    required this.video,
    required this.index,
    required this.keyword,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        final bloc = getIt<VideoFeedBloc>()
          ..feedType = VideoFeedType.detail
          ..add(
            VideoFeedEvent.loadVideos(
              refreshType: RefreshType.full,
              type: VideoFeedType.search,
              keyword: keyword,
            ),
          );
        context.pushNamed(
          RoutePaths.videoDetail.name,
          extra: {'bloc': bloc, 'index': index},
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(8.r),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                ImageUtils.networkImage(
                  video.coverUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Positioned(
                  bottom: 8.h,
                  left: 8.w,
                  child: Row(
                    children: [
                      Icon(
                        Remix.heart_3_fill,
                        size: 12.sp,
                        color: Colors.white,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        _formatCount(video.likeCount),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          shadows: const [
                            Shadow(color: Colors.black26, blurRadius: 4),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.white : AppColors.black,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      UserAvatar(avatarUrl: video.user?.avatar, size: 18.w),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          video.user?.nickname ?? video.user?.username ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 10000) return '${(count / 10000).toStringAsFixed(1)}万';
    return count.toString();
  }
}
