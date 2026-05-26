part of 'video_action_bloc.dart';

@freezed
sealed class VideoActionEvent with _$VideoActionEvent {
  const factory VideoActionEvent.likeVideo(
    int videoId, {
    required bool isLiked,
    required int likeCount,
  }) = _LikeVideo;

  const factory VideoActionEvent.followUser(
    int userId, {
    required bool isFollowing,
  }) = _FollowUser;

  const factory VideoActionEvent.favoriteVideo(
    int videoId, {
    required bool isFavorited,
    required int favoriteCount,
  }) = _FavoriteVideo;
}
