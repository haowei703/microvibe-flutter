import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:microvibe/features/message/domain/usecases/get_unread_message_count.dart';
import 'package:microvibe/features/message/domain/usecases/watch_messages.dart';
import 'package:microvibe/features/notification/domain/usecases/get_unread_notification_count.dart';

part 'notification_event.dart';
part 'notification_state.dart';
part 'notification_bloc.freezed.dart';

@lazySingleton
class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetUnreadMessageCountUseCase _getUnreadMessageCountUseCase;
  final GetUnreadNotificationCountUseCase _getUnreadNotificationCountUseCase;
  final WatchMessagesUseCase _watchMessagesUseCase;
  final MessageRepository _messageRepository;
  StreamSubscription? _messageSubscription;

  NotificationBloc(
    this._getUnreadMessageCountUseCase,
    this._getUnreadNotificationCountUseCase,
    this._watchMessagesUseCase,
    this._messageRepository,
  ) : super(const NotificationState()) {
    on<_RefreshUnreadCounts>(_onRefreshUnreadCounts);
    on<_ResetMessageCount>(_onResetMessageCount);
    on<_ResetNotificationCount>(_onResetNotificationCount);
    on<_StartWatching>(_onStartWatching);
    on<_StopWatching>(_onStopWatching);
  }

  void _onStartWatching(_StartWatching event, Emitter<NotificationState> emit) {
    _messageRepository.connectSocket();
    _messageSubscription?.cancel();
    _messageSubscription = _watchMessagesUseCase().listen((message) {
      if (!message.isMine) {
        add(const NotificationEvent.refreshUnreadCounts());
      }
    });
    add(const NotificationEvent.refreshUnreadCounts());
  }

  void _onStopWatching(_StopWatching event, Emitter<NotificationState> emit) {
    _messageSubscription?.cancel();
    _messageSubscription = null;
    _messageRepository.disconnectSocket();
    emit(const NotificationState());
  }

  Future<void> _onRefreshUnreadCounts(
    _RefreshUnreadCounts event,
    Emitter<NotificationState> emit,
  ) async {
    final results = await Future.wait([
      _getUnreadMessageCountUseCase().run(),
      _getUnreadNotificationCountUseCase().run(),
    ]);

    final messageResult = results[0];
    final notificationResult = results[1];

    emit(
      state.copyWith(
        unreadMessageCount: messageResult.getOrElse(() => 0),
        unreadNotificationCount: notificationResult.getOrElse(() => 0),
      ),
    );
  }

  void _onResetMessageCount(
    _ResetMessageCount event,
    Emitter<NotificationState> emit,
  ) {
    emit(state.copyWith(unreadMessageCount: 0));
  }

  void _onResetNotificationCount(
    _ResetNotificationCount event,
    Emitter<NotificationState> emit,
  ) {
    emit(state.copyWith(unreadNotificationCount: 0));
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
}
