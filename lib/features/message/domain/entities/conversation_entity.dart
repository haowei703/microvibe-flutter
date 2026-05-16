import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation_entity.freezed.dart';

@freezed
sealed class ConversationEntity with _$ConversationEntity {
  const factory ConversationEntity({
    required int id,
    required int userId,
    required String title,
    required String subtitle,
    required String avatar,
    required int unreadCount,
    required String timeStr,
  }) = _ConversationEntity;
}
