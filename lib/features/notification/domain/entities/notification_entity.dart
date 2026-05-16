import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

part 'notification_entity.freezed.dart';

enum NotificationType {
  @JsonValue(1)
  like,
  @JsonValue(2)
  comment,
  @JsonValue(3)
  follow,
  @JsonValue(4)
  mention,
  @JsonValue(5)
  system,
}

@freezed
sealed class NotificationEntity with _$NotificationEntity {
  const factory NotificationEntity({
    required int id,
    required NotificationType type,
    required UserEntity sender,
    VideoEntity? video,
    String? content,
    required DateTime createdAt,
    @Default(false) bool isRead,
    int? videoId,
    String? videoCoverUrl,
    String? videoTitle,
    int? commentId,
    String? commentContent,
    String? userTag,
  }) = _NotificationEntity;
}
