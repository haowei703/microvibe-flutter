import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';

abstract class NotificationRepository {
  /// 获取通知列表
  Task<Either<Failure, PageData<NotificationEntity>>> getNotifications({
    required int page,
    required int pageSize,
  });

  /// 获取未读通知数
  Task<Either<Failure, int>> getUnreadCount();

  /// 标记某条通知为已读
  Task<Either<Failure, void>> markAsRead(int id);

  /// 标记所有通知为已读
  Task<Either<Failure, void>> markAllAsRead();
}
