import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';

/// 用户主页"作品"tab 的 VideoFeedBloc
@injectable
class UserProfileMeVideoFeedBloc extends VideoFeedBloc {
  UserProfileMeVideoFeedBloc({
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

/// 用户主页"收藏"tab 的 VideoFeedBloc
@injectable
class UserProfileFavoritesVideoFeedBloc extends VideoFeedBloc {
  UserProfileFavoritesVideoFeedBloc({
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

/// 用户主页"喜欢"tab 的 VideoFeedBloc
@injectable
class UserProfileLikesVideoFeedBloc extends VideoFeedBloc {
  UserProfileLikesVideoFeedBloc({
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
