import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';
import 'package:microvibe/features/notification/domain/repositories/notification_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetNotificationsUseCase {
  final NotificationRepository repository;

  GetNotificationsUseCase(this.repository);

  Task<Either<Failure, PageData<NotificationEntity>>> call({
    required int page,
    required int pageSize,
  }) {
    return repository.getNotifications(page: page, pageSize: pageSize);
  }
}
