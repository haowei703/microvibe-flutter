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
  }

  Future<void> _onLikeVideo(
    _LikeVideo event,
    Emitter<VideoActionState> emit,
  ) async {
    final newIsLiked = !event.isLiked;
    final newLikeCount = event.likeCount + (newIsLiked ? 1 : -1);

    // 1. 乐观更新
    videoActionBus.fire(
      LikeSignal(
        videoId: event.videoId,
        isLiked: newIsLiked,
        likeCount: newLikeCount,
      ),
    );

    // 2. API 请求
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await likeVideo(
      LikeVideoParams(videoId: event.videoId, isLike: newIsLiked),
    ).run();

    result.fold(
      (failure) {
        ToastUtils.error(failure.message);
        // 回滚
        videoActionBus.fire(
          LikeSignal(
            videoId: event.videoId,
            isLiked: event.isLiked,
            likeCount: event.likeCount,
          ),
        );
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  Future<void> _onFollowUser(
    _FollowUser event,
    Emitter<VideoActionState> emit,
  ) async {
    final newIsFollowing = !event.isFollowing;

    // 1. 乐观更新
    videoActionBus.fire(
      FollowSignal(userId: event.userId, isFollowing: newIsFollowing),
    );

    // 2. API 请求
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await followUser(
      FollowUserParams(userId: event.userId, isFollow: newIsFollowing),
    ).run();

    result.fold(
      (failure) {
        ToastUtils.error(failure.message);
        // 回滚
        videoActionBus.fire(
          FollowSignal(userId: event.userId, isFollowing: event.isFollowing),
        );
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  Future<void> _onFavoriteVideo(
    _FavoriteVideo event,
    Emitter<VideoActionState> emit,
  ) async {
    final newIsFavorited = !event.isFavorited;
    final newFavoriteCount =
        event.favoriteCount + (newIsFavorited ? 1 : -1);

    // 1. 乐观更新
    videoActionBus.fire(
      FavoriteSignal(
        videoId: event.videoId,
        isFavorited: newIsFavorited,
        favoriteCount: newFavoriteCount,
      ),
    );

    // 2. API 请求
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await favoriteVideo(
      FavoriteVideoParams(
        videoId: event.videoId,
        isFavorite: newIsFavorited,
      ),
    ).run();

    result.fold(
      (failure) {
        ToastUtils.error(failure.message);
        // 回滚
        videoActionBus.fire(
          FavoriteSignal(
            videoId: event.videoId,
            isFavorited: event.isFavorited,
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
