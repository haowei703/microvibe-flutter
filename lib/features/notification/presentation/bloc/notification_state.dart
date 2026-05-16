part of 'notification_bloc.dart';

@freezed
sealed class NotificationState with _$NotificationState {
  const NotificationState._();

  const factory NotificationState({
    @Default(0) int unreadMessageCount,
    @Default(0) int unreadNotificationCount,
  }) = _NotificationState;

  int get totalUnreadCount => unreadMessageCount + unreadNotificationCount;
}
