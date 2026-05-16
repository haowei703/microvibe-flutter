import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/message/data/models/chat_message_model.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';

part 'conversation_model.freezed.dart';
part 'conversation_model.g.dart';

@freezed
sealed class ConversationModel with _$ConversationModel {
  const ConversationModel._();

  const factory ConversationModel({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    required String nickname,
    required String avatar,
    @JsonKey(name: 'last_message') ChatMessageModel? lastMessage,
    @JsonKey(name: 'unread_count') @Default(0) int unreadCount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _ConversationModel;

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ConversationModelFromJson(json);

  ConversationEntity toEntity() {
    // Format time
    final now = DateTime.now();
    final diff = now.difference(updatedAt);
    String timeStr;
    if (diff.inDays > 0) {
      timeStr = '${diff.inDays}天前';
    } else if (diff.inHours > 0) {
      timeStr = '${diff.inHours}小时前';
    } else if (diff.inMinutes > 0) {
      timeStr = '${diff.inMinutes}分钟前';
    } else {
      timeStr = '刚刚';
    }

    return ConversationEntity(
      id: id,
      userId: userId,
      title: nickname,
      subtitle: lastMessage?.content ?? '',
      avatar: avatar,
      unreadCount: unreadCount,
      timeStr: timeStr,
    );
  }
}
