part of 'notification_bloc.dart';

@freezed
sealed class NotificationEvent with _$NotificationEvent {
  const factory NotificationEvent.refreshUnreadCounts() = _RefreshUnreadCounts;
  const factory NotificationEvent.resetMessageCount() = _ResetMessageCount;
  const factory NotificationEvent.resetNotificationCount() =
      _ResetNotificationCount;
  const factory NotificationEvent.startWatching() = _StartWatching;
  const factory NotificationEvent.stopWatching() = _StopWatching;
}
