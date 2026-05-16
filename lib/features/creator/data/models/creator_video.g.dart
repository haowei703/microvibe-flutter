// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_video.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatorVideo _$CreatorVideoFromJson(Map<String, dynamic> json) =>
    _CreatorVideo(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      coverUrl: json['cover_url'] as String,
      status: (json['status'] as num).toInt(),
      playCount: (json['play_count'] as num).toInt(),
      likeCount: (json['like_count'] as num).toInt(),
      allowComment: json['allow_comment'] as bool,
      isPublic: json['is_public'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$CreatorVideoToJson(_CreatorVideo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover_url': instance.coverUrl,
      'status': instance.status,
      'play_count': instance.playCount,
      'like_count': instance.likeCount,
      'allow_comment': instance.allowComment,
      'is_public': instance.isPublic,
      'created_at': instance.createdAt.toIso8601String(),
    };
