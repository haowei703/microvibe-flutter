import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteChatMessageUseCase {
  final MessageRepository repository;

  DeleteChatMessageUseCase(this.repository);

  Task<Either<Failure, void>> call(int messageId) {
    return repository.deleteMessage(messageId);
  }
}
