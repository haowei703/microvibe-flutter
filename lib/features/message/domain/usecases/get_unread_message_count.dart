import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetUnreadMessageCountUseCase {
  final MessageRepository repository;

  GetUnreadMessageCountUseCase(this.repository);

  Task<Either<Failure, int>> call() {
    return repository.getUnreadCount();
  }
}
