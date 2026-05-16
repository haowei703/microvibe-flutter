// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'received_comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReceivedComment _$ReceivedCommentFromJson(Map<String, dynamic> json) =>
    _ReceivedComment(
      id: (json['id'] as num).toInt(),
      videoId: (json['video_id'] as num).toInt(),
      videoTitle: json['video_title'] as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      content: json['content'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      isPinned: json['is_pinned'] as bool? ?? false,
    );

Map<String, dynamic> _$ReceivedCommentToJson(_ReceivedComment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'video_id': instance.videoId,
      'video_title': instance.videoTitle,
      'user': instance.user,
      'content': instance.content,
      'created_at': instance.createdAt.toIso8601String(),
      'is_pinned': instance.isPinned,
    };
