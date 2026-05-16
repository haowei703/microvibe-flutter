import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';
import 'package:microvibe/features/notification/domain/repositories/notification_repository.dart';
import 'package:microvibe/features/notification/data/datasources/notification_remote_datasource.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl(this.remoteDataSource);

  @override
  Task<Either<Failure, PageData<NotificationEntity>>> getNotifications({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getNotifications(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (pageData) => PageData(
              list: pageData.list.map((model) => model.toEntity()).toList(),
              total: pageData.total,
              page: pageData.page,
              pageSize: pageData.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, int>> getUnreadCount() {
    return remoteDataSource.getUnreadCount();
  }

  @override
  Task<Either<Failure, void>> markAsRead(int id) {
    return remoteDataSource.markAsRead(id);
  }

  @override
  Task<Either<Failure, void>> markAllAsRead() {
    return remoteDataSource.markAllAsRead();
  }
}
