import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/notification/domain/repositories/notification_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class MarkNotificationAsReadUseCase {
  final NotificationRepository repository;

  MarkNotificationAsReadUseCase(this.repository);

  Task<Either<Failure, void>> call(int id) {
    return repository.markAsRead(id);
  }
}
