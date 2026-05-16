import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateOrGetConversationUseCase {
  final MessageRepository repository;

  CreateOrGetConversationUseCase(this.repository);

  Task<Either<Failure, ConversationEntity>> call(int targetUserId) {
    return repository.createOrGetConversation(targetUserId);
  }
}
