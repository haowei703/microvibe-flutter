import 'package:freezed_annotation/freezed_annotation.dart';

part 'creator_stats.freezed.dart';
part 'creator_stats.g.dart';

@freezed
sealed class CreatorStats with _$CreatorStats {
  const factory CreatorStats({
    @JsonKey(name: 'total_play_count') required int totalPlayCount,
    @JsonKey(name: 'total_like_count') required int totalLikeCount,
    @JsonKey(name: 'total_comment_count') required int totalCommentCount,
    @JsonKey(name: 'total_favorite_count') required int totalFavoriteCount,
    @JsonKey(name: 'total_share_count') required int totalShareCount,
    @JsonKey(name: 'total_videos') required int totalVideoCount,
    @JsonKey(name: 'follower_count') required int followerCount,
  }) = _CreatorStats;

  factory CreatorStats.fromJson(Map<String, dynamic> json) =>
      _$CreatorStatsFromJson(json);
}

@freezed
sealed class CreatorTrendingData with _$CreatorTrendingData {
  const factory CreatorTrendingData({
    required String date,
    @JsonKey(name: 'new_play') required int newPlay,
    @JsonKey(name: 'new_like') required int newLike,
    @JsonKey(name: 'new_comment') required int newComment,
    @JsonKey(name: 'new_favorite') required int newFavorite,
  }) = _CreatorTrendingData;

  factory CreatorTrendingData.fromJson(Map<String, dynamic> json) =>
      _$CreatorTrendingDataFromJson(json);
}
