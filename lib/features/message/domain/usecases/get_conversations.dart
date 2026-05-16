import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetConversationsUseCase {
  final MessageRepository repository;

  GetConversationsUseCase(this.repository);

  Task<Either<Failure, List<ConversationEntity>>> call() {
    return repository.getConversations();
  }
}
