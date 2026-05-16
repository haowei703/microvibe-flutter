// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_comment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateCommentRequest _$CreateCommentRequestFromJson(
  Map<String, dynamic> json,
) => _CreateCommentRequest(
  videoId: (json['video_id'] as num).toInt(),
  content: json['content'] as String,
  parentId: (json['parent_id'] as num?)?.toInt(),
  rootId: (json['root_id'] as num?)?.toInt(),
  replyToUserId: (json['reply_to_user_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreateCommentRequestToJson(
  _CreateCommentRequest instance,
) => <String, dynamic>{
  'video_id': instance.videoId,
  'content': instance.content,
  'parent_id': ?instance.parentId,
  'root_id': ?instance.rootId,
  'reply_to_user_id': ?instance.replyToUserId,
};
