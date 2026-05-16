// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageVideoInfo _$MessageVideoInfoFromJson(Map<String, dynamic> json) =>
    _MessageVideoInfo(
      coverUrl: json['cover_url'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$MessageVideoInfoToJson(_MessageVideoInfo instance) =>
    <String, dynamic>{'cover_url': instance.coverUrl, 'title': instance.title};

_ChatMessageModel _$ChatMessageModelFromJson(Map<String, dynamic> json) =>
    _ChatMessageModel(
      id: (json['id'] as num).toInt(),
      senderId: (json['sender_id'] as num).toInt(),
      receiverId: (json['receiver_id'] as num).toInt(),
      conversationId: (json['conversation_id'] as num).toInt(),
      type: (json['type'] as num?)?.toInt() ?? 1,
      content: json['content'] as String? ?? '',
      isMine: json['is_mine'] as bool? ?? false,
      isRead: json['is_read'] as bool? ?? false,
      readAt: json['read_at'] == null
          ? null
          : DateTime.parse(json['read_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      mediaUrl: json['media_url'] as String?,
      videoId: (json['video_id'] as num?)?.toInt(),
      sender: json['sender'] == null
          ? null
          : UserModel.fromJson(json['sender'] as Map<String, dynamic>),
      receiver: json['receiver'] == null
          ? null
          : UserModel.fromJson(json['receiver'] as Map<String, dynamic>),
      video: json['video'] == null
          ? null
          : MessageVideoInfo.fromJson(json['video'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatMessageModelToJson(_ChatMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sender_id': instance.senderId,
      'receiver_id': instance.receiverId,
      'conversation_id': instance.conversationId,
      'type': instance.type,
      'content': instance.content,
      'is_mine': instance.isMine,
      'is_read': instance.isRead,
      'read_at': instance.readAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'media_url': instance.mediaUrl,
      'video_id': instance.videoId,
      'sender': instance.sender,
      'receiver': instance.receiver,
      'video': instance.video,
    };
