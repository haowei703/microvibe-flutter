part of 'chat_bloc.dart';

@freezed
sealed class ChatEvent with _$ChatEvent {
  const factory ChatEvent.loadMessages({
    int? conversationId,
    int? targetUserId,
    String? username,
    String? avatarUrl,
  }) = LoadMessages;
  const factory ChatEvent.sendMessage({
    required String content,
    required ChatMessageType type,
    String? localFilePath,
    String? mediaUrl,
    int? videoId,
  }) = SendMessage;
  const factory ChatEvent.receiveMessage({required ChatMessageEntity message}) =
      ReceiveMessage;
  const factory ChatEvent.deleteMessage(int messageId) = DeleteMessage;
}
