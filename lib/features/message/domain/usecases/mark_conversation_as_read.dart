import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class MarkConversationAsReadUseCase {
  final MessageRepository repository;

  MarkConversationAsReadUseCase(this.repository);

  Task<Either<Failure, void>> call(int conversationId) {
    return repository.markConversationAsRead(conversationId);
  }
}
