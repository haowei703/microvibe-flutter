import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bloc.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/features/video/presentation/widgets/video_player_item.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';
import 'package:microvibe/shared/widgets/errors/network_error_placeholder.dart';
import 'package:microvibe/shared/widgets/loaders/refresh_header.dart';
import 'package:microvibe/shared/widgets/scroll/page_bouncing_physics.dart';
import 'package:microvibe/core/utils/toast_utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class VideoFeedPage extends StatelessWidget {
  final VideoFeedType type;
  final int? userId;
  final bool isPageActive;
  final int currentVideoIndex;
  final RefreshController? refreshController;
  final VoidCallback? onRefresh;

  const VideoFeedPage({
    super.key,
    this.type = VideoFeedType.recommended,
    this.userId,
    this.isPageActive = true,
    this.currentVideoIndex = 0,
    this.refreshController,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<VideoFeedBloc>()
            ..feedType = type
            ..add(
              VideoFeedEvent.loadVideos(
                refreshType: RefreshType.full,
                type: type,
              ),
            ),
        ),
        BlocProvider.value(value: getIt<VideoActionBloc>()),
      ],
      child: _VideoFeedView(
        type: type,
        userId: userId,
        isPageActive: isPageActive,
        currentVideoIndex: currentVideoIndex,
        refreshController: refreshController,
        onRefresh: onRefresh,
      ),
    );
  }
}

class _VideoFeedView extends StatefulWidget {
  final VideoFeedType type;
  final int? userId;
  final bool isPageActive;
  final int currentVideoIndex;
  final RefreshController? refreshController;
  final VoidCallback? onRefresh;
  const _VideoFeedView({
    required this.type,
    this.userId,
    required this.isPageActive,
    required this.currentVideoIndex,
    this.refreshController,
    this.onRefresh,
  });

  @override
  State<_VideoFeedView> createState() => _VideoFeedViewState();
}

class _VideoFeedViewState extends State<_VideoFeedView> {
  late final ScrollController _scrollController;
  int _currentIndex = 0;
  double _itemHeight = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_itemHeight <= 0) return;
    final index = (_scrollController.offset / _itemHeight).round();
    if (index != _currentIndex) {
      setState(() => _currentIndex = index);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      body: BlocConsumer<VideoFeedBloc, PagingState<int, VideoEntity>>(
        listener: (context, state) {
          if (state.status == PagingStatus.firstPageError) {
            ToastUtils.error('加载失败: ${state.error}');
          }
        },
        builder: (context, state) {
          final items = state.items ?? [];

          if (state.status == PagingStatus.firstPageError && items.isEmpty) {
            return NetworkErrorPlaceholder(
              onRetry: () {
                context.read<VideoFeedBloc>().add(
                  VideoFeedEvent.loadVideos(
                    refreshType: RefreshType.full,
                    type: widget.type,
                  ),
                );
              },
            );
          }

          if (items.isEmpty) {
            if (state.isLoading) {
              return const Center(child: LoadingAnimation());
            }
            if (state.status == PagingStatus.noItemsFound) {
              return Center(
                child: Text(
                  '暂无视频',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.white,
                  ),
                ),
              );
            }
            return const Center(
              child: CircularProgressIndicator(color: AppColors.white),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              _itemHeight = constraints.maxHeight;
              Widget listView = PagedListView<int, VideoEntity>(
                padding: EdgeInsets.zero,
                physics: widget.refreshController != null
                    ? const PageBouncingScrollPhysics()
                    : const PageScrollPhysics(),
                scrollController: _scrollController,
                state: state,
                itemExtent: _itemHeight,
                fetchNextPage: () {
                  context.read<VideoFeedBloc>().add(
                    VideoFeedEvent.loadVideos(
                      type: widget.type,
                      userId: widget.userId ?? 0,
                    ),
                  );
                },
                builderDelegate: PagedChildBuilderDelegate<VideoEntity>(
                  firstPageProgressIndicatorBuilder: (_) =>
                      const Center(child: LoadingAnimation()),
                  newPageProgressIndicatorBuilder: (_) =>
                      const Center(child: LoadingAnimation()),
                  itemBuilder: (context, video, index) {
                    return SizedBox(
                      height: _itemHeight,
                      child: VideoPlayerItem(
                        videoData: video,
                        isActive: widget.isPageActive && _currentIndex == index,
                        onLike: () {
                          context.read<VideoActionBloc>().add(
                            VideoActionEvent.likeVideo(
                              video.id,
                              feedType: widget.type,
                            ),
                          );
                        },
                        onFollow: () {
                          context.read<VideoActionBloc>().add(
                            VideoActionEvent.followUser(
                              video.userId,
                              feedType: widget.type,
                            ),
                          );
                        },
                        onFavorite: () {
                          context.read<VideoActionBloc>().add(
                            VideoActionEvent.favoriteVideo(
                              video.id,
                              feedType: widget.type,
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              );

              if (widget.refreshController != null) {
                return SmartRefresher(
                  controller: widget.refreshController!,
                  header: const RefreshHeader(),
                  onRefresh: widget.onRefresh,
                  child: listView,
                );
              }
              return listView;
            },
          );
        },
      ),
    );
  }
}
