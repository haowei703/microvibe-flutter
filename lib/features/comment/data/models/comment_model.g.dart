// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommentModel _$CommentModelFromJson(Map<String, dynamic> json) =>
    _CommentModel(
      id: (json['id'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      videoId: (json['video_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      content: json['content'] as String,
      parentId: (json['parent_id'] as num?)?.toInt(),
      rootId: (json['root_id'] as num?)?.toInt(),
      replyToUserId: (json['reply_to_user_id'] as num?)?.toInt(),
      likeCount: (json['like_count'] as num).toInt(),
      replyCount: (json['reply_count'] as num).toInt(),
      status: $enumDecode(_$CommentStatusEnumMap, json['status']),
      userName: json['user_name'] as String?,
      userAvatar: json['user_avatar'] as String?,
      isLiked: json['is_liked'] as bool?,
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      replyToUser: json['reply_to_user'] == null
          ? null
          : UserModel.fromJson(json['reply_to_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CommentModelToJson(_CommentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'video_id': instance.videoId,
      'user_id': instance.userId,
      'content': instance.content,
      'parent_id': instance.parentId,
      'root_id': instance.rootId,
      'reply_to_user_id': instance.replyToUserId,
      'like_count': instance.likeCount,
      'reply_count': instance.replyCount,
      'status': _$CommentStatusEnumMap[instance.status]!,
      'user_name': instance.userName,
      'user_avatar': instance.userAvatar,
      'is_liked': instance.isLiked,
      'user': instance.user,
      'reply_to_user': instance.replyToUser,
    };

const _$CommentStatusEnumMap = {
  CommentStatus.deleted: 0,
  CommentStatus.normal: 1,
  CommentStatus.reviewing: 2,
  CommentStatus.violated: 3,
};
