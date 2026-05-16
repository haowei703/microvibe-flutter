part of 'video_action_bloc.dart';

@freezed
sealed class VideoActionEvent with _$VideoActionEvent {
  const factory VideoActionEvent.likeVideo(
    int videoId, {
    required VideoFeedType feedType,
  }) = _LikeVideo;

  const factory VideoActionEvent.followUser(
    int userId, {
    required VideoFeedType feedType,
  }) = _FollowUser;

  const factory VideoActionEvent.favoriteVideo(
    int videoId, {
    required VideoFeedType feedType,
  }) = _FavoriteVideo;

  // 内部事件：用于握手成功后执行具体的业务逻辑
  @internal
  const factory VideoActionEvent.internalExecuteLike({
    required int videoId,
    required bool isLike,
    required int likeCount,
  }) = _InternalExecuteLike;

  @internal
  const factory VideoActionEvent.internalExecuteFollow({
    required int userId,
    required bool isFollow,
  }) = _InternalExecuteFollow;

  @internal
  const factory VideoActionEvent.internalExecuteFavorite({
    required int videoId,
    required bool isFavorite,
    required int favoriteCount,
  }) = _InternalExecuteFavorite;
}
