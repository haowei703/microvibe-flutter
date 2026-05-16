import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/message/data/datasources/message_socket_datasource.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:microvibe/features/message/data/datasources/message_remote_datasource.dart';
import 'package:microvibe/features/message/data/datasources/chat_local_data_source.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: MessageRepository)
class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource remoteDataSource;
  final ChatLocalDataSource localDataSource;
  final MessageSocketDataSource socketDataSource;

  MessageRepositoryImpl(
    this.remoteDataSource,
    this.localDataSource,
    this.socketDataSource,
  );

  @override
  Task<Either<Failure, List<ConversationEntity>>> getConversations() {
    return Task(() async {
      final result = await remoteDataSource.getConversations().run();

      return result.map(
        (pageData) => pageData.list.map((model) => model.toEntity()).toList(),
      );
    });
  }

  @override
  Task<Either<Failure, ConversationEntity>> createOrGetConversation(
    int targetUserId,
  ) {
    return Task(() async {
      final result = await remoteDataSource
          .createOrGetConversation(targetUserId)
          .run();

      return result.map((model) => model.toEntity());
    });
  }

  @override
  Task<Either<Failure, PageData<ChatMessageEntity>>> getChatHistory({
    required int conversationId,
    required int page,
    required int pageSize,
  }) {
    return Task(() async {
      final result = await remoteDataSource
          .getChatHistory(
            conversationId: conversationId,
            page: page,
            pageSize: pageSize,
          )
          .run();

      return result.map(
        (pageData) => PageData(
          list: pageData.list.map((model) => model.toEntity()).toList(),
          total: pageData.total,
          page: pageData.page,
          pageSize: pageData.pageSize,
        ),
      );
    });
  }

  @override
  Task<Either<Failure, void>> sendMessage({
    required int conversationId,
    required String content,
    int type = 1,
    String? mediaUrl,
    int? videoId,
  }) {
    return remoteDataSource.sendMessage(
      conversationId: conversationId,
      content: content,
      type: type,
      mediaUrl: mediaUrl,
      videoId: videoId,
    );
  }

  @override
  Task<Either<Failure, int>> getUnreadCount() {
    return remoteDataSource.getUnreadCount();
  }

  @override
  Task<Either<Failure, void>> markAsRead(int messageId) {
    return remoteDataSource.markAsRead(messageId);
  }

  @override
  Task<Either<Failure, void>> markConversationAsRead(int conversationId) {
    return remoteDataSource.markConversationAsRead(conversationId);
  }

  @override
  Task<Either<Failure, void>> deleteMessage(int messageId) {
    return remoteDataSource.deleteMessage(messageId);
  }

  @override
  Task<Either<Failure, void>> deleteConversation(int conversationId) {
    return Task(() async {
      await localDataSource.deleteConversation(conversationId);
      return const Right(null);
    });
  }

  @override
  Stream<ChatMessageEntity> watchMessages() {
    return socketDataSource.messageStream.map((model) => model.toEntity());
  }

  @override
  void connectSocket() {
    socketDataSource.connect();
  }

  @override
  void disconnectSocket() {
    socketDataSource.disconnect();
  }
}
