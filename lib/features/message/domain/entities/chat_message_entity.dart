import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message_entity.freezed.dart';

enum ChatMessageType { text, video, image, audio, videoShare }

@freezed
sealed class ChatMessageEntity with _$ChatMessageEntity {
  const factory ChatMessageEntity({
    required int id,
    required int senderId,
    required int receiverId,
    required int conversationId,
    required ChatMessageType type,
    required String content,
    required DateTime createdAt,
    required bool isMine,
    required bool isRead,
    DateTime? readAt,
    String? senderNickname,
    String? senderAvatar,
    String? imageUrl,
    String? videoUrl,
    String? audioUrl,
    int? videoId,
    String? videoCoverUrl,
    String? videoTitle,
    @Default(false) bool isUploading,
    @Default(0.0) double uploadProgress,
  }) = _ChatMessageEntity;
}
