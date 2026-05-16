enum VideoFeedType {
  recommended,
  following,
  friends,
  me,
  favorites,
  likes,
  search,
  detail, // 视频详情页专用，避免与来源页面的 Bloc 冲突
}

sealed class VideoActionSignal {
  final int id; // videoId or userId
  const VideoActionSignal(this.id);
}

// 请求初始化数据 (从 VideoActionBloc -> VideoFeedBloc)
// feedType 指定由哪个 VideoFeedBloc 响应，避免多实例重复回复
class LikeStateRequest extends VideoActionSignal {
  final VideoFeedType feedType;
  const LikeStateRequest(super.videoId, {required this.feedType});
}

class FollowStateRequest extends VideoActionSignal {
  final VideoFeedType feedType;
  const FollowStateRequest(super.userId, {required this.feedType});
}

class FavoriteStateRequest extends VideoActionSignal {
  final VideoFeedType feedType;
  const FavoriteStateRequest(super.videoId, {required this.feedType});
}

// 提供初始化数据 (从 VideoFeedBloc -> VideoActionBloc)
class LikeStateResponse extends VideoActionSignal {
  final bool isLiked;
  final int likeCount;
  const LikeStateResponse({
    required int videoId,
    required this.isLiked,
    required this.likeCount,
  }) : super(videoId);
}

class FollowStateResponse extends VideoActionSignal {
  final bool isFollowing;
  const FollowStateResponse({required int userId, required this.isFollowing})
    : super(userId);
}

class FavoriteStateResponse extends VideoActionSignal {
  final bool isFavorited;
  final int favoriteCount;
  const FavoriteStateResponse({
    required int videoId,
    required this.isFavorited,
    required this.favoriteCount,
  }) : super(videoId);
}

// 最终操作信号 (从 VideoActionBloc -> VideoFeedBloc)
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
