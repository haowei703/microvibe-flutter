import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';

part 'chat_message_model.freezed.dart';
part 'chat_message_model.g.dart';

@freezed
sealed class MessageVideoInfo with _$MessageVideoInfo {
  const factory MessageVideoInfo({
    @JsonKey(name: 'cover_url') String? coverUrl,
    String? title,
  }) = _MessageVideoInfo;

  factory MessageVideoInfo.fromJson(Map<String, dynamic> json) =>
      _$MessageVideoInfoFromJson(json);
}

@freezed
sealed class ChatMessageModel with _$ChatMessageModel {
  const ChatMessageModel._();

  const factory ChatMessageModel({
    required int id,
    @JsonKey(name: 'sender_id') required int senderId,
    @JsonKey(name: 'receiver_id') required int receiverId,
    @JsonKey(name: 'conversation_id') required int conversationId,
    @Default(1) int type,
    @Default('') String content,
    @JsonKey(name: 'is_mine') @Default(false) bool isMine,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
    @JsonKey(name: 'read_at') DateTime? readAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'media_url') String? mediaUrl,
    @JsonKey(name: 'video_id') int? videoId,
    UserModel? sender,
    UserModel? receiver,
    MessageVideoInfo? video,
  }) = _ChatMessageModel;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);

  ChatMessageEntity toEntity() {
    final mappedType = _mapType(type);

    return ChatMessageEntity(
      id: id,
      senderId: senderId,
      receiverId: receiverId,
      conversationId: conversationId,
      type: mappedType,
      content: content,
      createdAt: createdAt,
      isMine: isMine,
      isRead: isRead,
      readAt: readAt,
      senderNickname: sender?.nickname ?? sender?.username,
      senderAvatar: sender?.avatar,
      imageUrl: mappedType == ChatMessageType.image ? mediaUrl : null,
      videoUrl: mappedType == ChatMessageType.video ? mediaUrl : null,
      audioUrl: mappedType == ChatMessageType.audio ? mediaUrl : null,
      videoId: videoId,
      videoCoverUrl: video?.coverUrl,
      videoTitle: video?.title,
    );
  }

  static ChatMessageType _mapType(int type) {
    switch (type) {
      case 1:
        return ChatMessageType.text;
      case 2:
        return ChatMessageType.image;
      case 3:
        return ChatMessageType.video;
      case 4:
        return ChatMessageType.audio;
      case 5:
        return ChatMessageType.videoShare;
      default:
        return ChatMessageType.text;
    }
  }
}
