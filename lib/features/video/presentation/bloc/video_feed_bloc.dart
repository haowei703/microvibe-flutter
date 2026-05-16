import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/constants/api_constants.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/usecases/get_recommended_videos.dart';
import 'package:microvibe/features/video/domain/usecases/get_following_videos.dart';
import 'package:microvibe/features/video/domain/usecases/get_friends_videos.dart';
import 'package:microvibe/features/video/domain/usecases/get_user_videos_usecase.dart';
import 'package:microvibe/features/video/domain/usecases/get_my_videos_usecase.dart';
import 'package:microvibe/features/interaction/domain/usecases/get_liked_videos_usecase.dart';
import 'package:microvibe/features/interaction/domain/usecases/get_favorite_videos_usecase.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:collection/collection.dart';
import 'package:microvibe/features/search/domain/usecases/search_videos_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/search_params.dart';
import 'package:microvibe/features/video/domain/usecases/get_video_detail_usecase.dart';

part 'video_feed_event.dart';
part 'video_feed_bloc.freezed.dart';

enum RefreshType {
  none, // 不刷新，加载下一页
  full, // 全量刷新，清空数据显示 loading
  silent, // 静默刷新，保留数据后台更新
}

@injectable
class VideoFeedBloc
    extends Bloc<VideoFeedEvent, PagingState<int, VideoEntity>> {
  final GetRecommendedVideos getRecommendedVideos;
  final GetFollowingVideos getFollowingVideos;
  final GetFriendsVideos getFriendsVideos;
  final GetUserVideosUseCase getUserVideosUseCase;
  final GetMyVideosUseCase getMyVideosUseCase;
  final GetLikedVideosUseCase getLikedVideosUseCase;
  final GetFavoriteVideosUseCase getFavoriteVideosUseCase;
  final SearchVideosUseCase searchVideosUseCase;
  final GetVideoDetailUseCase getVideoDetailUseCase;
  final VideoActionBus videoActionBus;
  StreamSubscription? _actionSubscription;

  /// 当前 bloc 负责的 feed 类型，用于过滤 StateRequest，避免多实例重复响应
  VideoFeedType? feedType;

  VideoFeedBloc({
    required this.getRecommendedVideos,
    required this.getFollowingVideos,
    required this.getFriendsVideos,
    required this.getUserVideosUseCase,
    required this.getMyVideosUseCase,
    required this.getLikedVideosUseCase,
    required this.getFavoriteVideosUseCase,
    required this.searchVideosUseCase,
    required this.getVideoDetailUseCase,
    required this.videoActionBus,
  }) : super(
         PagingState<int, VideoEntity>(
           pages: [],
           keys: [],
           hasNextPage: true,
           isLoading: false,
         ),
       ) {
    on<_LoadVideos>(_onFetchNextPage);
    on<_LoadSingleVideo>(_onLoadSingleVideo);
    on<_LoadWithVideos>(_onLoadWithVideos);
    on<_VideoActionFired>(_onVideoActionFired);
    on<_InitialStateRequest>(_onInitialStateRequest);

    // 监听行为总线
    _actionSubscription = videoActionBus.signals.listen((signal) {
      if (signal is LikeSignal ||
          signal is FollowSignal ||
          signal is FavoriteSignal ||
          signal is CommentCountChangedSignal) {
        add(VideoFeedEvent.videoActionFired(signal));
      } else if (signal is LikeStateRequest ||
          signal is FollowStateRequest ||
          signal is FavoriteStateRequest) {
        // 只响应与自己 feedType 匹配的 request，避免多实例重复回复
        final requestFeedType = switch (signal) {
          LikeStateRequest s => s.feedType,
          FollowStateRequest s => s.feedType,
          FavoriteStateRequest s => s.feedType,
          _ => null,
        };
        if (requestFeedType != null && requestFeedType == feedType) {
          add(VideoFeedEvent.initialStateRequest(signal));
        }
      } else if (signal is RefreshFeedSignal) {
        add(
          VideoFeedEvent.loadVideos(
            refreshType: RefreshType.full,
            type: signal.type,
          ),
        );
      }
    });
  }

  @override
  Future<void> close() {
    _actionSubscription?.cancel();
    return super.close();
  }

  Future<void> _onFetchNextPage(
    _LoadVideos event,
    Emitter<PagingState<int, VideoEntity>> emit,
  ) async {
    final isRefresh = event.refreshType != RefreshType.none;

    if (!isRefresh && (state.isLoading || !state.hasNextPage)) return;
    if (isRefresh && state.isLoading) return;

    final int currentPageKey = isRefresh
        ? 1
        : ((state.keys == null || state.keys!.isEmpty) ? 1 : state.keys!.last);

    // 根据刷新类型决定是否清空数据和显示 loading
    if (event.refreshType == RefreshType.full) {
      // 全量刷新：清空数据，显示 loading
      emit(
        PagingState<int, VideoEntity>(
          pages: [],
          keys: [],
          hasNextPage: true,
          isLoading: true,
        ),
      );
    } else if (event.refreshType == RefreshType.none) {
      // 加载下一页：保留数据，显示 loading
      emit(state.copyWith(isLoading: true, error: null));
    }
    // RefreshType.silent：静默刷新，不修改 state，直接请求数据

    // 根据类型选择不同的 use case
    final result = await (switch (event.type) {
      VideoFeedType.following => getFollowingVideos(
        GetFollowingVideosParams(page: currentPageKey),
      ),
      VideoFeedType.friends => getFriendsVideos(
        GetFriendsVideosParams(page: currentPageKey),
      ),
      VideoFeedType.me when event.userId != 0 => getUserVideosUseCase(
        GetUserVideosParams(userId: event.userId, page: currentPageKey),
      ),
      VideoFeedType.me when event.userId == 0 => getMyVideosUseCase(
        GetMyVideosParams(page: currentPageKey),
      ),
      VideoFeedType.likes when event.userId != 0 => getLikedVideosUseCase(
        GetLikedVideosParams(
          userId: event.userId,
          page: currentPageKey,
          pageSize: 10,
        ),
      ),
      VideoFeedType.favorites when event.userId != 0 =>
        getFavoriteVideosUseCase(
          GetFavoriteVideosParams(
            userId: event.userId,
            page: currentPageKey,
            pageSize: 10,
          ),
        ),
      VideoFeedType.search when event.keyword != null => searchVideosUseCase(
        SearchPageParams(keyword: event.keyword!, page: currentPageKey),
      ),
      VideoFeedType.search when event.userId != 0 => getUserVideosUseCase(
        GetUserVideosParams(userId: event.userId, page: currentPageKey),
      ),
      _ => getRecommendedVideos(
        GetRecommendedVideosParams(page: currentPageKey),
      ),
    }).run();

    result.fold(
      (failure) {
        emit(state.copyWith(error: failure.message, isLoading: false));
        if (isRefresh) {
          videoActionBus.fire(RefreshFinishedSignal(event.type));
        }
      },
      (pageData) {
        final List<VideoEntity> newItems = pageData.list
            .map(
              (v) => v.copyWith(
                coverUrl: ApiConstants.normalizeUrl(v.coverUrl),
                videoUrl: ApiConstants.normalizeUrl(v.videoUrl),
              ),
            )
            .toList();
        final bool hasMore = pageData.total > (currentPageKey * 10);
        final int nextKey = currentPageKey + 1;

        emit(
          state.copyWith(
            pages: isRefresh ? [newItems] : [...?state.pages, newItems],
            keys: isRefresh ? [nextKey] : [...?state.keys, nextKey],
            hasNextPage: hasMore,
            isLoading: false,
          ),
        );

        if (isRefresh) {
          videoActionBus.fire(RefreshFinishedSignal(event.type));
        }
      },
    );
  }

  Future<void> _onLoadSingleVideo(
    _LoadSingleVideo event,
    Emitter<PagingState<int, VideoEntity>> emit,
  ) async {
    final result = await getVideoDetailUseCase(event.videoId).run();
    result.fold(
      (_) {
        emit(state.copyWith(error: '加载失败', isLoading: false));
      },
      (video) {
        emit(
          state.copyWith(
            pages: [
              [video],
            ],
            keys: [1],
            hasNextPage: false,
            isLoading: false,
          ),
        );
      },
    );
  }

  void _onLoadWithVideos(
    _LoadWithVideos event,
    Emitter<PagingState<int, VideoEntity>> emit,
  ) {
    final videos = event.videos
        .map(
          (v) => v.copyWith(
            coverUrl: ApiConstants.normalizeUrl(v.coverUrl),
            videoUrl: ApiConstants.normalizeUrl(v.videoUrl),
          ),
        )
        .toList();

    emit(
      state.copyWith(
        pages: [videos],
        keys: [1],
        hasNextPage: false,
        isLoading: false,
      ),
    );
  }

  void _onVideoActionFired(
    _VideoActionFired event,
    Emitter<PagingState<int, VideoEntity>> emit,
  ) {
    final signal = event.signal;

    final updatedPages = state.pages?.map((page) {
      return page.map((video) {
        if (signal is LikeSignal && video.id == signal.id) {
          return video.copyWith(
            isLiked: signal.isLiked,
            likeCount: signal.likeCount,
          );
        } else if (signal is FavoriteSignal && video.id == signal.id) {
          return video.copyWith(
            isFavorited: signal.isFavorited,
            favoriteCount: signal.favoriteCount,
          );
        } else if (signal is FollowSignal && video.userId == signal.id) {
          return video.copyWith(isFollowing: signal.isFollowing);
        } else if (signal is CommentCountChangedSignal &&
            video.id == signal.id) {
          return video.copyWith(
            commentCount: video.commentCount + signal.delta,
          );
        }
        return video;
      }).toList();
    }).toList();

    emit(state.copyWith(pages: updatedPages));
  }

  void _onInitialStateRequest(
    _InitialStateRequest event,
    Emitter<PagingState<int, VideoEntity>> emit,
  ) {
    final signal = event.signal;

    if (signal is LikeStateRequest) {
      final video = state.items?.firstWhereOrNull((v) => v.id == signal.id);
      if (video != null) {
        videoActionBus.fire(
          LikeStateResponse(
            videoId: video.id,
            isLiked: video.isLiked,
            likeCount: video.likeCount,
          ),
        );
      }
    } else if (signal is FollowStateRequest) {
      final video = state.items?.firstWhereOrNull((v) => v.userId == signal.id);
      if (video != null) {
        videoActionBus.fire(
          FollowStateResponse(
            userId: video.userId,
            isFollowing: video.isFollowing,
          ),
        );
      }
    } else if (signal is FavoriteStateRequest) {
      final video = state.items?.firstWhereOrNull((v) => v.id == signal.id);
      if (video != null) {
        videoActionBus.fire(
          FavoriteStateResponse(
            videoId: video.id,
            isFavorited: video.isFavorited,
            favoriteCount: video.favoriteCount,
          ),
        );
      }
    }
  }
}
