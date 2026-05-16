import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/notification/data/datasources/notification_remote_datasource.dart';
import 'package:microvibe/features/notification/data/models/notification_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NotificationRemoteDataSource)
class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final NotificationApiClient apiClient;

  NotificationRemoteDataSourceImpl(Dio dio)
    : apiClient = NotificationApiClient(dio);

  @override
  Task<Either<Failure, PageData<NotificationModel>>> getNotifications({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getNotifications(page, pageSize),
      tag: 'NotificationAPI.getNotifications',
    );
  }

  @override
  Task<Either<Failure, int>> getUnreadCount() {
    return apiCall(
      () => apiClient.getUnreadCount(),
      tag: 'NotificationAPI.getUnreadCount',
    ).map((either) => either.map((response) => response.count));
  }

  @override
  Task<Either<Failure, void>> markAsRead(int id) {
    return apiCall(
      () => apiClient.markAsRead(id),
      tag: 'NotificationAPI.markAsRead',
    );
  }

  @override
  Task<Either<Failure, void>> markAllAsRead() {
    return apiCall(
      () => apiClient.markAllAsRead(),
      tag: 'NotificationAPI.markAllAsRead',
    );
  }
}
