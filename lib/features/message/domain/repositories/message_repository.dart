import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';

/// 消息仓库接口
abstract class MessageRepository {
  /// 获取会话列表
  Task<Either<Failure, List<ConversationEntity>>> getConversations();

  /// 创建或获取会话
  Task<Either<Failure, ConversationEntity>> createOrGetConversation(
    int targetUserId,
  );

  /// 获取会话的聊天记录
  Task<Either<Failure, PageData<ChatMessageEntity>>> getChatHistory({
    required int conversationId,
    required int page,
    required int pageSize,
  });

  /// 发送消息
  Task<Either<Failure, void>> sendMessage({
    required int conversationId,
    required String content,
    int type = 1, // 1: text, 2: image, 3: video, 4: audio
    String? mediaUrl,
    int? videoId,
  });

  /// 获取未读消息总数
  Task<Either<Failure, int>> getUnreadCount();

  /// 标记消息为已读
  Task<Either<Failure, void>> markAsRead(int messageId);

  /// 标记会话为已读
  Task<Either<Failure, void>> markConversationAsRead(int conversationId);

  /// 删除消息
  Task<Either<Failure, void>> deleteMessage(int messageId);

  /// 删除会话
  Task<Either<Failure, void>> deleteConversation(int conversationId);

  /// 监听实时消息
  Stream<ChatMessageEntity> watchMessages();

  /// 连接 WebSocket
  void connectSocket();

  /// 断开 WebSocket
  void disconnectSocket();
}
