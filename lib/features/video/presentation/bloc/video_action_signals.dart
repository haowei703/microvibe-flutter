enum VideoFeedType {
  recommended,
  following,
  friends,
  me,
  favorites,
  likes,
  search,
}

sealed class VideoActionSignal {
  final int id; // videoId or userId
  const VideoActionSignal(this.id);
}

// 操作结果信号 (从 VideoActionBloc -> VideoFeedBloc，用于状态同步)
class LikeSignal extends VideoActionSignal {
  final bool isLiked;
  final int likeCount;
  const LikeSignal({
    required int videoId,
    required this.isLiked,
    required this.likeCount,
  }) : super(videoId);
}

class FavoriteSignal extends VideoActionSignal {
  final bool isFavorited;
  final int favoriteCount;
  const FavoriteSignal({
    required int videoId,
    required this.isFavorited,
    required this.favoriteCount,
  }) : super(videoId);
}

class FollowSignal extends VideoActionSignal {
  final int userId;
  final bool isFollowing;
  const FollowSignal({required this.userId, required this.isFollowing})
    : super(userId);
}

class RefreshFeedSignal extends VideoActionSignal {
  final VideoFeedType type;
  const RefreshFeedSignal(this.type) : super(0);
}

class RefreshFinishedSignal extends VideoActionSignal {
  final VideoFeedType type;
  const RefreshFinishedSignal(this.type) : super(0);
}

class CommentCountChangedSignal extends VideoActionSignal {
  final int delta;
  const CommentCountChangedSignal({required int videoId, this.delta = 1})
    : super(videoId);
}
