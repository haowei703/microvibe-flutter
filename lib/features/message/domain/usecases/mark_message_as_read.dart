import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class MarkMessageAsReadUseCase {
  final MessageRepository repository;

  MarkMessageAsReadUseCase(this.repository);

  Task<Either<Failure, void>> call(int messageId) {
    return repository.markAsRead(messageId);
  }
}
