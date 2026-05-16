import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';
import 'package:microvibe/features/message/domain/usecases/get_conversations.dart';
import 'package:microvibe/features/message/domain/usecases/delete_chat_session.dart';
import 'package:microvibe/features/message/data/datasources/chat_local_data_source.dart';
import 'package:microvibe/features/notification/domain/usecases/get_notifications.dart';
import 'package:microvibe/features/message/domain/usecases/get_unread_message_count.dart';
import 'package:microvibe/features/notification/domain/usecases/get_unread_notification_count.dart';
import 'package:microvibe/features/message/domain/usecases/watch_messages.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_event.dart';
import 'package:microvibe/features/message/presentation/bloc/messages_state.dart';

@injectable
class MessagesBloc extends Bloc<MessagesEvent, MessagesState> {
  final GetConversationsUseCase _getConversationsUseCase;
  final GetNotificationsUseCase _getNotificationsUseCase;
  final GetUnreadMessageCountUseCase _getUnreadMessageCountUseCase;
  final GetUnreadNotificationCountUseCase _getUnreadNotificationCountUseCase;
  final DeleteChatSessionUseCase _deleteChatSessionUseCase;
  final ChatLocalDataSource _localDataSource;
  final WatchMessagesUseCase _watchMessagesUseCase;
  StreamSubscription? _messageSubscription;

  MessagesBloc(
    this._getConversationsUseCase,
    this._getNotificationsUseCase,
    this._getUnreadMessageCountUseCase,
    this._getUnreadNotificationCountUseCase,
    this._deleteChatSessionUseCase,
    this._localDataSource,
    this._watchMessagesUseCase,
  ) : super(const MessagesState()) {
    on<MessagesEvent>((event, emit) async {
      await event.map(
        loadMessages: (e) => _onLoadMessages(emit),
        refresh: (e) => _onLoadMessages(emit),
        deleteSession: (e) => _onDeleteSession(e.conversationId, emit),
        startWatching: (e) => _onStartWatching(emit),
        stopWatching: (e) => _onStopWatching(emit),
      );
    });
  }

  Future<void> _onStartWatching(Emitter<MessagesState> emit) async {
    _messageSubscription?.cancel();
    _messageSubscription = _watchMessagesUseCase().listen((_) {
      add(const MessagesEvent.loadMessages());
    });
    await _onLoadMessages(emit);
  }

  Future<void> _onStopWatching(Emitter<MessagesState> emit) async {
    _messageSubscription?.cancel();
    _messageSubscription = null;
    emit(const MessagesState());
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadMessages(Emitter<MessagesState> emit) async {
    emit(state.copyWith(status: MessagesStatus.loading));

    final results = await Future.wait([
      _getConversationsUseCase().run(),
      _getNotificationsUseCase(page: 1, pageSize: 20).run(),
      _getUnreadMessageCountUseCase().run(),
      _getUnreadNotificationCountUseCase().run(),
      _localDataSource.getConversations(),
    ]);

    final conversationResult =
        results[0] as Either<Failure, List<ConversationEntity>>;
    final notificationResult =
        results[1] as Either<Failure, PageData<NotificationEntity>>;
    final unreadMessageResult = results[2] as Either<Failure, int>;
    final unreadNotificationResult = results[3] as Either<Failure, int>;
    final localSessions = results[4] as List;

    conversationResult.fold(
      (failure) => emit(
        state.copyWith(
          status: MessagesStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (remoteConversations) {
        notificationResult.fold(
          (failure) => emit(
            state.copyWith(
              status: MessagesStatus.failure,
              errorMessage: failure.message,
            ),
          ),
          (notificationsPage) {
            // Merge local and remote
            final mergedConversations = <int, ConversationEntity>{};

            // Add local sessions first
            for (final session in localSessions) {
              final key = session.id;
              mergedConversations[key] = ConversationEntity(
                id: key,
                userId: session.userId,
                title: session.nickname ?? '未知用户',
                subtitle: session.lastMessage ?? '暂无消息',
                timeStr: _formatTime(session.lastTime),
                avatar: session.avatarUrl,
                unreadCount: session.unreadCount,
              );
            }

            // Overwrite with remote data (often more accurate)
            for (final conv in remoteConversations) {
              mergedConversations[conv.id] = conv;
            }

            final sortedMessages = mergedConversations.values.toList()
              ..sort((a, b) => _compareTime(b.timeStr, a.timeStr));

            emit(
              state.copyWith(
                status: MessagesStatus.success,
                conversations: sortedMessages,
                notifications: notificationsPage.list,
                unreadMessageCount: unreadMessageResult.getOrElse(() => 0),
                unreadNotificationCount: unreadNotificationResult.getOrElse(
                  () => 0,
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }

  int _compareTime(String a, String b) {
    return a.compareTo(b);
  }

  Future<void> _onDeleteSession(
    int conversationId,
    Emitter<MessagesState> emit,
  ) async {
    final result = await _deleteChatSessionUseCase(conversationId).run();

    await result.fold(
      (failure) async {
        if (!emit.isDone) {
          emit(state.copyWith(errorMessage: failure.message));
        }
      },
      (_) async {
        await _localDataSource.deleteConversation(conversationId);

        if (!emit.isDone) {
          final currentMessages = List<ConversationEntity>.from(
            state.conversations,
          );
          currentMessages.removeWhere((msg) => msg.id == conversationId);
          emit(state.copyWith(conversations: currentMessages));
        }
      },
    );
  }
}
