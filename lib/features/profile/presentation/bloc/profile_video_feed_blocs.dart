import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';

/// 个人主页"作品"tab 的 VideoFeedBloc
@injectable
class ProfileMeVideoFeedBloc extends VideoFeedBloc {
  ProfileMeVideoFeedBloc({
    required super.getRecommendedVideos,
    required super.getFollowingVideos,
    required super.getFriendsVideos,
    required super.getUserVideosUseCase,
    required super.getMyVideosUseCase,
    required super.getLikedVideosUseCase,
    required super.getFavoriteVideosUseCase,
    required super.searchVideosUseCase,
    required super.getVideoDetailUseCase,
    required super.videoActionBus,
  }) {
    feedType = VideoFeedType.me;
  }
}

/// 个人主页"收藏"tab 的 VideoFeedBloc
@injectable
class ProfileFavoritesVideoFeedBloc extends VideoFeedBloc {
  ProfileFavoritesVideoFeedBloc({
    required super.getRecommendedVideos,
    required super.getFollowingVideos,
    required super.getFriendsVideos,
    required super.getUserVideosUseCase,
    required super.getMyVideosUseCase,
    required super.getLikedVideosUseCase,
    required super.getFavoriteVideosUseCase,
    required super.searchVideosUseCase,
    required super.getVideoDetailUseCase,
    required super.videoActionBus,
  }) {
    feedType = VideoFeedType.favorites;
  }
}

/// 个人主页"喜欢"tab 的 VideoFeedBloc
@injectable
class ProfileLikesVideoFeedBloc extends VideoFeedBloc {
  ProfileLikesVideoFeedBloc({
    required super.getRecommendedVideos,
    required super.getFollowingVideos,
    required super.getFriendsVideos,
    required super.getUserVideosUseCase,
    required super.getMyVideosUseCase,
    required super.getLikedVideosUseCase,
    required super.getFavoriteVideosUseCase,
    required super.searchVideosUseCase,
    required super.getVideoDetailUseCase,
    required super.videoActionBus,
  }) {
    feedType = VideoFeedType.likes;
  }
}
