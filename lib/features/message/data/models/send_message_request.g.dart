// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SendMessageRequest _$SendMessageRequestFromJson(Map<String, dynamic> json) =>
    _SendMessageRequest(
      conversationId: (json['conversation_id'] as num).toInt(),
      content: json['content'] as String,
      type: (json['type'] as num).toInt(),
      mediaUrl: json['media_url'] as String?,
      videoId: (json['video_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SendMessageRequestToJson(_SendMessageRequest instance) =>
    <String, dynamic>{
      'conversation_id': instance.conversationId,
      'content': instance.content,
      'type': instance.type,
      'media_url': instance.mediaUrl,
      'video_id': instance.videoId,
    };
