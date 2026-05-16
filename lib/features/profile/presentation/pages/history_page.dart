import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:microvibe/features/profile/presentation/bloc/history_bloc.dart';
import 'package:microvibe/features/profile/presentation/widgets/acrylic_progress_badge.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/shared/widgets/loaders/refresh_header.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';
import 'package:microvibe/features/video/domain/entities/video_history_entity.dart';
import 'package:microvibe/features/auth/domain/entities/visitor_entity.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<HistoryBloc>()
            ..add(const HistoryEvent.loadVideoHistory(refresh: true)),
      child: const HistoryView(),
    );
  }
}

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: 1,
    ); // 默认选中“视频”
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    if (_tabController.index == 0) {
      // 当切换到“用户”标签时，加载访客记录（使用缓存优先）
      context.read<HistoryBloc>().add(
        const HistoryEvent.loadVisitorHistory(refresh: false, visited: true),
      );
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged); // 重要：移除监听
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('观看历史', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.white),
            onPressed: () {
              showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  title: const Text(
                    '确定清空?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  content: const Text(
                    '清空后，以往观看记录不再展示',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                  actionsAlignment: MainAxisAlignment.spaceEvenly,
                  actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.black54,
                      ),
                      child: const Text('取消', style: TextStyle(fontSize: 15)),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.black87,
                      ),
                      child: const Text(
                        '确定',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ).then((confirmed) {
                if (confirmed == true && context.mounted) {
                  context.read<HistoryBloc>().add(
                    const HistoryEvent.clearVideoHistory(),
                  );
                }
              });
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.secondary,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: const [
            Tab(text: '用户'),
            Tab(text: '视频'),
            Tab(text: '影视线'),
            Tab(text: '直播'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _VisitorHistoryTab(),
          _VideoHistoryTab(),
          _PlaceholderTab(name: '影视线'),
          _PlaceholderTab(name: '直播'),
        ],
      ),
    );
  }
}

class _VideoHistoryTab extends StatefulWidget {
  const _VideoHistoryTab();

  @override
  State<_VideoHistoryTab> createState() => _VideoHistoryTabState();
}

class _VideoHistoryTabState extends State<_VideoHistoryTab>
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

  PagingState<int, VideoHistoryEntity> _getTabState(
    HistoryState state,
    bool? finished,
  ) {
    if (finished == null) return state.allVideos;
    if (finished) return state.finishedVideos;
    return state.unfinishedVideos;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<HistoryBloc, HistoryState>(
      listenWhen: (prev, curr) {
        final currentFilter = curr.videoFilterFinished;
        final prevTabState = _getTabState(prev, currentFilter);
        final currTabState = _getTabState(curr, currentFilter);
        return prevTabState.isLoading && !currTabState.isLoading;
      },
      listener: (context, state) {
        _refreshController.refreshCompleted();
      },
      child: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) {
          final currentFilter = state.videoFilterFinished;
          final tabState = _getTabState(state, currentFilter);

          if (tabState.isLoading &&
              (tabState.items == null || tabState.items!.isEmpty)) {
            return Column(
              children: [
                _buildFilterBar(context, currentFilter),
                const Expanded(child: Center(child: LoadingAnimation())),
              ],
            );
          }

          return Column(
            children: [
              _buildFilterBar(context, currentFilter),
              Expanded(
                child: SmartRefresher(
                  controller: _refreshController,
                  header: const RefreshHeader(),
                  onRefresh: () {
                    context.read<HistoryBloc>().add(
                      HistoryEvent.loadVideoHistory(
                        refresh: true,
                        finished: currentFilter,
                      ),
                    );
                  },
                  child: PagedGridView<int, VideoHistoryEntity>(
                    state: tabState,
                    padding: EdgeInsets.all(2.w),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 3 / 4,
                          crossAxisSpacing: 2,
                          mainAxisSpacing: 2,
                        ),
                    fetchNextPage: () {
                      context.read<HistoryBloc>().add(
                        HistoryEvent.loadVideoHistory(
                          refresh: false,
                          finished: currentFilter,
                        ),
                      );
                    },
                    builderDelegate:
                        PagedChildBuilderDelegate<VideoHistoryEntity>(
                          firstPageProgressIndicatorBuilder: (_) =>
                              const Center(child: LoadingAnimation()),
                          newPageProgressIndicatorBuilder: (_) =>
                              const Center(child: LoadingAnimation()),
                          itemBuilder: (context, item, index) {
                            return GestureDetector(
                              onTap: () {
                                final historyState = context
                                    .read<HistoryBloc>()
                                    .state;
                                final tabState = _getTabState(
                                  historyState,
                                  currentFilter,
                                );
                                final videos =
                                    tabState.items
                                        ?.where((h) => h.video != null)
                                        .map((h) => h.video!)
                                        .toList() ??
                                    [];
                                if (videos.isEmpty) return;
                                final bloc = getIt<VideoFeedBloc>()
                                  ..feedType = VideoFeedType.detail
                                  ..add(
                                    VideoFeedEvent.loadWithVideos(
                                      videos: videos,
                                    ),
                                  );
                                context.pushNamed(
                                  RoutePaths.videoDetail.name,
                                  extra: {'bloc': bloc, 'index': index},
                                );
                              },
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: ImageUtils.networkImage(
                                      item.video?.coverUrl ?? '',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    top: 6.h,
                                    left: 6.w,
                                    child: AcrylicProgressBadge(
                                      position: item.position,
                                      duration: item.duration,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          noItemsFoundIndicatorBuilder: (_) => Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 200.h),
                              const Center(
                                child: Text(
                                  '暂无观看历史',
                                  style: TextStyle(color: Colors.white60),
                                ),
                              ),
                            ],
                          ),
                        ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context, bool? currentFilter) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: [
          _FilterChip(
            label: '全部',
            isSelected: currentFilter == null,
            onTap: () {
              context.read<HistoryBloc>().add(
                const HistoryEvent.loadVideoHistory(
                  refresh: false,
                  finished: null,
                ),
              );
            },
          ),
          SizedBox(width: 8.w),
          _FilterChip(
            label: '未看完',
            isSelected: currentFilter == false,
            onTap: () {
              context.read<HistoryBloc>().add(
                const HistoryEvent.loadVideoHistory(
                  refresh: false,
                  finished: false,
                ),
              );
            },
          ),
          SizedBox(width: 8.w),
          _FilterChip(
            label: '已看完',
            isSelected: currentFilter == true,
            onTap: () {
              context.read<HistoryBloc>().add(
                const HistoryEvent.loadVideoHistory(
                  refresh: false,
                  finished: true,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white24 : Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          border: isSelected ? null : Border.all(color: Colors.white30),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white60,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }
}

class _VisitorHistoryTab extends StatefulWidget {
  const _VisitorHistoryTab();

  @override
  State<_VisitorHistoryTab> createState() => _VisitorHistoryTabState();
}

class _VisitorHistoryTabState extends State<_VisitorHistoryTab>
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

  PagingState<int, VisitorEntity> _getTabState(HistoryState state) {
    return state.isShowingVisited
        ? state.visitedHistory
        : state.visitorsHistory;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<HistoryBloc, HistoryState>(
      listenWhen: (prev, curr) {
        final prevTabState = _getTabState(prev);
        final currTabState = _getTabState(curr);
        return prevTabState.isLoading && !currTabState.isLoading;
      },
      listener: (context, state) {
        _refreshController.refreshCompleted();
      },
      child: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) {
          final tabState = _getTabState(state);

          if (tabState.isLoading &&
              (tabState.items == null || tabState.items!.isEmpty)) {
            return Column(
              children: [
                _buildTypeBar(context, state.isShowingVisited),
                const Expanded(child: Center(child: LoadingAnimation())),
              ],
            );
          }

          return Column(
            children: [
              // 分类切换 (我看过/谁看过我)
              _buildTypeBar(context, state.isShowingVisited),
              Expanded(
                child: SmartRefresher(
                  controller: _refreshController,
                  header: const RefreshHeader(),
                  onRefresh: () {
                    context.read<HistoryBloc>().add(
                      HistoryEvent.loadVisitorHistory(
                        refresh: true,
                        visited: state.isShowingVisited,
                      ),
                    );
                  },
                  child: PagedListView<int, VisitorEntity>(
                    state: tabState,
                    padding: EdgeInsets.all(16.w),
                    fetchNextPage: () {
                      context.read<HistoryBloc>().add(
                        HistoryEvent.loadVisitorHistory(
                          refresh: false,
                          visited: state.isShowingVisited,
                        ),
                      );
                    },
                    builderDelegate: PagedChildBuilderDelegate<VisitorEntity>(
                      firstPageProgressIndicatorBuilder: (_) =>
                          const Center(child: LoadingAnimation()),
                      newPageProgressIndicatorBuilder: (_) =>
                          const Center(child: LoadingAnimation()),
                      itemBuilder: (context, item, index) {
                        final visitTimeStr =
                            item.visitTime?.toString().split('.').first ?? '';
                        return BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, authState) {
                            final currentUserId = authState.maybeWhen(
                              authenticated: (me) => me.id,
                              orElse: () => null,
                            );
                            final isMe = currentUserId == item.id;

                            return InkWell(
                              onTap: () {
                                if (isMe) {
                                  context.go(RoutePaths.profile.path);
                                } else {
                                  context.pushNamed(
                                    RoutePaths.userProfile.name,
                                    pathParameters: {'userId': '${item.id}'},
                                  );
                                }
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 12.h,
                                ),
                                child: Row(
                                  children: [
                                    UserAvatar(
                                      avatarUrl: item.avatar,
                                      size: 48,
                                    ),
                                    SizedBox(width: 12.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.nickname,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          if (visitTimeStr.isNotEmpty) ...[
                                            SizedBox(height: 4.h),
                                            Text(
                                              '访问时间: $visitTimeStr',
                                              style: TextStyle(
                                                color: Colors.white60,
                                                fontSize: 12.sp,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    if (isMe)
                                      Icon(
                                        Remix.arrow_right_s_line,
                                        color: Colors.white38,
                                        size: 24.sp,
                                      )
                                    else
                                      SizedBox(
                                        width: 80.w,
                                        height: 32.h,
                                        child: OutlinedButton(
                                          onPressed: () {},
                                          style: OutlinedButton.styleFrom(
                                            backgroundColor: item.isFollowed
                                                ? Colors.transparent
                                                : AppColors.secondary,
                                            side: BorderSide(
                                              color: item.isFollowed
                                                  ? Colors.white38
                                                  : AppColors.secondary,
                                              width: 1,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.r),
                                            ),
                                            padding: EdgeInsets.zero,
                                          ),
                                          child: Text(
                                            item.isFollowed ? '已关注' : '关注',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 13.sp,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      noItemsFoundIndicatorBuilder: (_) => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 200.h),
                          const Center(
                            child: Text(
                              '暂无访客记录',
                              style: TextStyle(color: Colors.white60),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTypeBar(BuildContext context, bool isVisited) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: [
          _FilterChip(
            label: '浏览足迹',
            isSelected: isVisited,
            onTap: () {
              context.read<HistoryBloc>().add(
                const HistoryEvent.loadVisitorHistory(
                  refresh: false,
                  visited: true,
                ),
              );
            },
          ),
          SizedBox(width: 8.w),
          _FilterChip(
            label: '最近访客',
            isSelected: !isVisited,
            onTap: () {
              context.read<HistoryBloc>().add(
                const HistoryEvent.loadVisitorHistory(
                  refresh: false,
                  visited: false,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  final String name;
  const _PlaceholderTab({required this.name});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('$name 内容即将上线', style: const TextStyle(color: Colors.white)),
    );
  }
}
