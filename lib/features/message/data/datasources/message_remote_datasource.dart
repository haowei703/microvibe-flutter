import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/message/data/models/chat_message_model.dart';
import 'package:microvibe/features/message/data/models/conversation_model.dart';

abstract class MessageRemoteDataSource {
  Task<Either<Failure, PageData<ConversationModel>>> getConversations();
  Task<Either<Failure, ConversationModel>> createOrGetConversation(
    int targetUserId,
  );
  Task<Either<Failure, PageData<ChatMessageModel>>> getChatHistory({
    required int conversationId,
    required int page,
    required int pageSize,
  });
  Task<Either<Failure, void>> sendMessage({
    required int conversationId,
    required String content,
    int type = 1,
    String? mediaUrl,
    int? videoId,
  });
  Task<Either<Failure, int>> getUnreadCount();
  Task<Either<Failure, void>> markAsRead(int messageId);
  Task<Either<Failure, void>> markConversationAsRead(int conversationId);
  Task<Either<Failure, void>> deleteMessage(int messageId);
}
