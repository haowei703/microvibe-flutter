// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatorStats _$CreatorStatsFromJson(Map<String, dynamic> json) =>
    _CreatorStats(
      totalPlayCount: (json['total_play_count'] as num).toInt(),
      totalLikeCount: (json['total_like_count'] as num).toInt(),
      totalCommentCount: (json['total_comment_count'] as num).toInt(),
      totalFavoriteCount: (json['total_favorite_count'] as num).toInt(),
      totalShareCount: (json['total_share_count'] as num).toInt(),
      totalVideoCount: (json['total_videos'] as num).toInt(),
      followerCount: (json['follower_count'] as num).toInt(),
    );

Map<String, dynamic> _$CreatorStatsToJson(_CreatorStats instance) =>
    <String, dynamic>{
      'total_play_count': instance.totalPlayCount,
      'total_like_count': instance.totalLikeCount,
      'total_comment_count': instance.totalCommentCount,
      'total_favorite_count': instance.totalFavoriteCount,
      'total_share_count': instance.totalShareCount,
      'total_videos': instance.totalVideoCount,
      'follower_count': instance.followerCount,
    };

_CreatorTrendingData _$CreatorTrendingDataFromJson(Map<String, dynamic> json) =>
    _CreatorTrendingData(
      date: json['date'] as String,
      newPlay: (json['new_play'] as num).toInt(),
      newLike: (json['new_like'] as num).toInt(),
      newComment: (json['new_comment'] as num).toInt(),
      newFavorite: (json['new_favorite'] as num).toInt(),
    );

Map<String, dynamic> _$CreatorTrendingDataToJson(
  _CreatorTrendingData instance,
) => <String, dynamic>{
  'date': instance.date,
  'new_play': instance.newPlay,
  'new_like': instance.newLike,
  'new_comment': instance.newComment,
  'new_favorite': instance.newFavorite,
};
