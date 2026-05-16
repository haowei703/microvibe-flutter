import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetChatHistoryUseCase {
  final MessageRepository repository;

  GetChatHistoryUseCase(this.repository);

  Task<Either<Failure, PageData<ChatMessageEntity>>> call({
    required int conversationId,
    required int page,
    required int pageSize,
  }) {
    return repository.getChatHistory(
      conversationId: conversationId,
      page: page,
      pageSize: pageSize,
    );
  }
}
