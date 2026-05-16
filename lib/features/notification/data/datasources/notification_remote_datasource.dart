import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/unread_count_response.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/notification/data/models/notification_model.dart';
import 'package:retrofit/retrofit.dart';

part 'notification_remote_datasource.g.dart';

abstract class NotificationRemoteDataSource {
  Task<Either<Failure, PageData<NotificationModel>>> getNotifications({
    required int page,
    required int pageSize,
  });
  Task<Either<Failure, int>> getUnreadCount();
  Task<Either<Failure, void>> markAsRead(int id);
  Task<Either<Failure, void>> markAllAsRead();
}

@RestApi()
abstract class NotificationApiClient {
  factory NotificationApiClient(Dio dio, {String baseUrl}) =
      _NotificationApiClient;

  @GET('/api/v1/notifications')
  Future<ApiResponse<PageData<NotificationModel>>> getNotifications(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/notifications/unread/count')
  Future<ApiResponse<UnreadCountResponse>> getUnreadCount();

  @POST('/api/v1/notifications/{id}/read')
  Future<ApiResponse<void>> markAsRead(@Path('id') int id);

  @POST('/api/v1/notifications/read-all')
  Future<ApiResponse<void>> markAllAsRead();
}
