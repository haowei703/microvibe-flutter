import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/notification/domain/entities/notification_entity.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
sealed class NotificationModel with _$NotificationModel {
  const NotificationModel._();

  const factory NotificationModel({
    required int id,
    required int type,
    UserModel? sender,
    VideoModel? video,
    String? content,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
    @JsonKey(name: 'video_id') int? videoId,
    @JsonKey(name: 'video_cover_url') String? videoCoverUrl,
    @JsonKey(name: 'video_title') String? videoTitle,
    @JsonKey(name: 'comment_id') int? commentId,
    @JsonKey(name: 'comment_content') String? commentContent,
    @JsonKey(name: 'user_tag') String? userTag,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  NotificationEntity toEntity() {
    return NotificationEntity(
      id: id,
      type: _mapType(type),
      sender: sender!.toEntity(),
      video: video?.toEntity(),
      content: content,
      createdAt: createdAt,
      isRead: isRead,
      videoId: videoId,
      videoCoverUrl: videoCoverUrl,
      videoTitle: videoTitle,
      commentId: commentId,
      commentContent: commentContent,
      userTag: userTag,
    );
  }

  static NotificationType _mapType(int type) {
    switch (type) {
      case 1:
        return NotificationType.like;
      case 2:
        return NotificationType.comment;
      case 3:
        return NotificationType.follow;
      case 4:
        return NotificationType.mention;
      default:
        return NotificationType.system;
    }
  }
}
