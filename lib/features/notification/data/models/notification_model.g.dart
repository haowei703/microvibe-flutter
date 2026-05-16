// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    _NotificationModel(
      id: (json['id'] as num).toInt(),
      type: (json['type'] as num).toInt(),
      sender: json['sender'] == null
          ? null
          : UserModel.fromJson(json['sender'] as Map<String, dynamic>),
      video: json['video'] == null
          ? null
          : VideoModel.fromJson(json['video'] as Map<String, dynamic>),
      content: json['content'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      isRead: json['is_read'] as bool? ?? false,
      videoId: (json['video_id'] as num?)?.toInt(),
      videoCoverUrl: json['video_cover_url'] as String?,
      videoTitle: json['video_title'] as String?,
      commentId: (json['comment_id'] as num?)?.toInt(),
      commentContent: json['comment_content'] as String?,
      userTag: json['user_tag'] as String?,
    );

Map<String, dynamic> _$NotificationModelToJson(_NotificationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'sender': instance.sender,
      'video': instance.video,
      'content': instance.content,
      'created_at': instance.createdAt.toIso8601String(),
      'is_read': instance.isRead,
      'video_id': instance.videoId,
      'video_cover_url': instance.videoCoverUrl,
      'video_title': instance.videoTitle,
      'comment_id': instance.commentId,
      'comment_content': instance.commentContent,
      'user_tag': instance.userTag,
    };
