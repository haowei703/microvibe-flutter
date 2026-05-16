import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_entity.freezed.dart';

/// 评论状态枚举
enum CommentStatus {
  /// 已删除
  @JsonValue(0)
  deleted,

  /// 正常
  @JsonValue(1)
  normal,

  /// 审核中
  @JsonValue(2)
  reviewing,

  /// 违规
  @JsonValue(3)
  violated,
}

/// 评论实体
@freezed
sealed class CommentEntity with _$CommentEntity {
  const factory CommentEntity({
    required int id,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int videoId,
    required int userId,
    required String content,
    int? parentId,
    int? rootId,
    int? replyToUserId,
    required int likeCount,
    required int replyCount,
    required CommentStatus status,

    // 扩展字段（用于显示）
    String? userName,
    String? userAvatar,
    String? replyToUserName,
    bool? isLiked,
  }) = _CommentEntity;
}
