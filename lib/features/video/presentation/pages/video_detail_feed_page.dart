import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bloc.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/features/video/presentation/widgets/video_player_item.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';
import 'package:remixicon/remixicon.dart';

/// 视频详情全屏播放页
/// 接收来源页面的 VideoFeedBloc 实例，共享视频列表数据
class VideoDetailFeedPage extends StatelessWidget {
  final VideoFeedBloc bloc;
  final int initialIndex;

  const VideoDetailFeedPage({
    super.key,
    required this.bloc,
    this.initialIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: bloc),
        BlocProvider.value(value: getIt<VideoActionBloc>()),
      ],
      child: _VideoDetailFeedView(initialIndex: initialIndex),
    );
  }
}

class _VideoDetailFeedView extends StatefulWidget {
  final int initialIndex;

  const _VideoDetailFeedView({required this.initialIndex});

  @override
  State<_VideoDetailFeedView> createState() => _VideoDetailFeedViewState();
}

class _VideoDetailFeedViewState extends State<_VideoDetailFeedView> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 使用源 VideoFeedBloc 的 feedType（不硬编码 VideoFeedType.detail），
    // 确保总线请求的 feedType 匹配，避免 VideoFeedBloc 过滤器丢弃请求
    final sourceFeedType =
        context.read<VideoFeedBloc>().feedType ?? VideoFeedType.recommended;

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Remix.arrow_left_s_line, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<VideoFeedBloc, PagingState<int, VideoEntity>>(
        builder: (context, state) {
          final items = state.items ?? [];

          if (items.isEmpty) {
            return const Center(child: LoadingAnimation());
          }

          return PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: items.length,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
              if (index >= items.length - 3 &&
                  state.hasNextPage &&
                  !state.isLoading) {
                context.read<VideoFeedBloc>().add(
                  const VideoFeedEvent.loadVideos(),
                );
              }
            },
            itemBuilder: (context, index) {
              final video = items[index];
              return VideoPlayerItem(
                videoData: video,
                isActive: _currentIndex == index,
                onLike: () {
                  context.read<VideoActionBloc>().add(
                    VideoActionEvent.likeVideo(
                      video.id,
                      feedType: sourceFeedType,
                    ),
                  );
                },
                onFollow: () {
                  context.read<VideoActionBloc>().add(
                    VideoActionEvent.followUser(
                      video.userId,
                      feedType: sourceFeedType,
                    ),
                  );
                },
                onFavorite: () {
                  context.read<VideoActionBloc>().add(
                    VideoActionEvent.favoriteVideo(
                      video.id,
                      feedType: sourceFeedType,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
