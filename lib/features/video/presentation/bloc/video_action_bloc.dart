import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/interaction/domain/usecases/like_video_usecase.dart';
import 'package:microvibe/features/interaction/domain/usecases/favorite_video_usecase.dart';
import 'package:microvibe/features/social/domain/usecases/follow_user_usecase.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:stream_transform/stream_transform.dart';

import 'package:microvibe/core/utils/toast_utils.dart';

part 'video_action_event.dart';
part 'video_action_state.dart';
part 'video_action_bloc.freezed.dart';

/// 事件转换器：防抖处理
EventTransformer<E> debounce<E>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}

@lazySingleton
class VideoActionBloc extends Bloc<VideoActionEvent, VideoActionState> {
  final LikeVideoUseCase likeVideo;
  final FollowUserUseCase followUser;
  final FavoriteVideoUseCase favoriteVideo;
  final VideoActionBus videoActionBus;
  StreamSubscription? _busSubscription;

  VideoActionBloc({
    required this.likeVideo,
    required this.followUser,
    required this.favoriteVideo,
    required this.videoActionBus,
  }) : super(const VideoActionState()) {
    // 对外部触发事件进行防抖处理，防止连续点击连发请求
    on<_LikeVideo>(
      _onLikeVideo,
      transformer: debounce(const Duration(milliseconds: 300)),
    );
    on<_FollowUser>(
      _onFollowUser,
      transformer: debounce(const Duration(milliseconds: 300)),
    );
    on<_FavoriteVideo>(
      _onFavoriteVideo,
      transformer: debounce(const Duration(milliseconds: 300)),
    );

    on<_InternalExecuteLike>(_onInternalExecuteLike);
    on<_InternalExecuteFollow>(_onInternalExecuteFollow);
    on<_InternalExecuteFavorite>(_onInternalExecuteFavorite);

    // 监听总线：处理来自 VideoFeedBloc 的状态当前数据获取结果
    _busSubscription = videoActionBus.signals.listen((signal) {
      if (signal is LikeStateResponse) {
        add(
          VideoActionEvent.internalExecuteLike(
            videoId: signal.id,
            isLike: !signal.isLiked, // 切换状态
            likeCount: signal.likeCount,
          ),
        );
      } else if (signal is FollowStateResponse) {
        add(
          VideoActionEvent.internalExecuteFollow(
            userId: signal.id,
            isFollow: !signal.isFollowing,
          ),
        );
      } else if (signal is FavoriteStateResponse) {
        add(
          VideoActionEvent.internalExecuteFavorite(
            videoId: signal.id,
            isFavorite: !signal.isFavorited,
            favoriteCount: signal.favoriteCount,
          ),
        );
      }
    });
  }

  @override
  Future<void> close() {
    _busSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLikeVideo(
    _LikeVideo event,
    Emitter<VideoActionState> emit,
  ) async {
    videoActionBus.fire(
      LikeStateRequest(event.videoId, feedType: event.feedType),
    );
  }

  Future<void> _onFollowUser(
    _FollowUser event,
    Emitter<VideoActionState> emit,
  ) async {
    videoActionBus.fire(
      FollowStateRequest(event.userId, feedType: event.feedType),
    );
  }

  Future<void> _onFavoriteVideo(
    _FavoriteVideo event,
    Emitter<VideoActionState> emit,
  ) async {
    videoActionBus.fire(
      FavoriteStateRequest(event.videoId, feedType: event.feedType),
    );
  }

  Future<void> _onInternalExecuteLike(
    _InternalExecuteLike event,
    Emitter<VideoActionState> emit,
  ) async {
    // -------------------------------------------------------------------------
    // 1. 乐观更新：立刻通知 UI 层进行状态变更
    // -------------------------------------------------------------------------
    final newIsLiked = event.isLike;
    final newLikeCount = event.likeCount + (newIsLiked ? 1 : -1);

    videoActionBus.fire(
      LikeSignal(
        videoId: event.videoId,
        isLiked: newIsLiked,
        likeCount: newLikeCount,
      ),
    );

    // -------------------------------------------------------------------------
    // 2. 发起 API 请求
    // -------------------------------------------------------------------------
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await likeVideo(
      LikeVideoParams(videoId: event.videoId, isLike: event.isLike),
    ).run();

    result.fold(
      (failure) {
        // ---------------------------------------------------------------------
        // 3. 请求失败：执行回滚
        // ---------------------------------------------------------------------
        ToastUtils.error(failure.message);
        videoActionBus.fire(
          LikeSignal(
            videoId: event.videoId,
            isLiked: !newIsLiked,
            likeCount: event.likeCount, // 回滚回原始数值
          ),
        );
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (_) {
        // 请求成功：不需要再发信号，因为 UI 已经乐观更新过了
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  Future<void> _onInternalExecuteFollow(
    _InternalExecuteFollow event,
    Emitter<VideoActionState> emit,
  ) async {
    // 1. 乐观更新
    videoActionBus.fire(
      FollowSignal(userId: event.userId, isFollowing: event.isFollow),
    );

    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await followUser(
      FollowUserParams(userId: event.userId, isFollow: event.isFollow),
    ).run();

    result.fold(
      (failure) {
        // 2. 失败回滚
        ToastUtils.error(failure.message);
        videoActionBus.fire(
          FollowSignal(userId: event.userId, isFollowing: !event.isFollow),
        );
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  Future<void> _onInternalExecuteFavorite(
    _InternalExecuteFavorite event,
    Emitter<VideoActionState> emit,
  ) async {
    // 1. 乐观更新
    final newIsFavorited = event.isFavorite;
    final newFavoriteCount = event.favoriteCount + (newIsFavorited ? 1 : -1);

    videoActionBus.fire(
      FavoriteSignal(
        videoId: event.videoId,
        isFavorited: newIsFavorited,
        favoriteCount: newFavoriteCount,
      ),
    );

    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await favoriteVideo(
      FavoriteVideoParams(videoId: event.videoId, isFavorite: event.isFavorite),
    ).run();

    result.fold(
      (failure) {
        // 2. 失败回滚
        ToastUtils.error(failure.message);
        videoActionBus.fire(
          FavoriteSignal(
            videoId: event.videoId,
            isFavorited: !newIsFavorited,
            favoriteCount: event.favoriteCount,
          ),
        );
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }
}
