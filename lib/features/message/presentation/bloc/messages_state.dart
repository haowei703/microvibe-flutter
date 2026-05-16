import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/message/domain/entities/story_entity.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';

part 'messages_state.freezed.dart';

enum MessagesStatus { initial, loading, success, failure }

@freezed
sealed class MessagesState with _$MessagesState {
  const factory MessagesState({
    @Default(MessagesStatus.initial) MessagesStatus status,
    @Default([]) List<StoryEntity> stories,
    @Default([]) List<ConversationEntity> conversations,
    @Default([]) List<NotificationEntity> notifications,
    @Default(0) int unreadMessageCount,
    @Default(0) int unreadNotificationCount,
    String? errorMessage,
  }) = _MessagesState;
}
