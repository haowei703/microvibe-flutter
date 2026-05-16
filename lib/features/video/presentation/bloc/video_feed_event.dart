part of 'video_feed_bloc.dart';

@freezed
sealed class VideoFeedEvent with _$VideoFeedEvent {
  const factory VideoFeedEvent.loadVideos({
    @Default(RefreshType.none) RefreshType refreshType,
    @Default(VideoFeedType.recommended) VideoFeedType type,
    @Default(0) int userId,
    String? keyword,
  }) = _LoadVideos;

  const factory VideoFeedEvent.loadSingleVideo({required int videoId}) =
      _LoadSingleVideo;

  const factory VideoFeedEvent.loadWithVideos({
    required List<VideoEntity> videos,
  }) = _LoadWithVideos;

  const factory VideoFeedEvent.videoActionFired(VideoActionSignal signal) =
      _VideoActionFired;

  const factory VideoFeedEvent.initialStateRequest(VideoActionSignal signal) =
      _InitialStateRequest;
}
