import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';

part 'comment_model.freezed.dart';
part 'comment_model.g.dart';

/// 评论模型
@freezed
sealed class CommentModel with _$CommentModel {
  const CommentModel._();

  const factory CommentModel({
    required int id,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'video_id') required int videoId,
    @JsonKey(name: 'user_id') required int userId,
    required String content,
    @JsonKey(name: 'parent_id') int? parentId,
    @JsonKey(name: 'root_id') int? rootId,
    @JsonKey(name: 'reply_to_user_id') int? replyToUserId,
    @JsonKey(name: 'like_count') required int likeCount,
    @JsonKey(name: 'reply_count') required int replyCount,
    required CommentStatus status,

    // 扩展字段（用于显示）
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_avatar') String? userAvatar,
    @JsonKey(name: 'is_liked') bool? isLiked,
    UserModel? user,
    @JsonKey(name: 'reply_to_user') UserModel? replyToUser,
  }) = _CommentModel;

  /// 从 JSON 创建
  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);

  /// 转换为实体
  CommentEntity toEntity() {
    return CommentEntity(
      id: id,
      createdAt: createdAt,
      updatedAt: updatedAt,
      videoId: videoId,
      userId: userId,
      content: content,
      parentId: parentId,
      rootId: rootId,
      replyToUserId: replyToUserId,
      likeCount: likeCount,
      replyCount: replyCount,
      status: status,
      userName: userName ?? user?.nickname ?? user?.username,
      userAvatar: userAvatar ?? user?.avatar,
      replyToUserName: replyToUser?.nickname ?? replyToUser?.username,
      isLiked: isLiked,
    );
  }

  /// 从实体创建
  factory CommentModel.fromEntity(CommentEntity entity) {
    return CommentModel(
      id: entity.id,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      videoId: entity.videoId,
      userId: entity.userId,
      content: entity.content,
      parentId: entity.parentId,
      rootId: entity.rootId,
      replyToUserId: entity.replyToUserId,
      likeCount: entity.likeCount,
      replyCount: entity.replyCount,
      status: entity.status,
      userName: entity.userName,
      userAvatar: entity.userAvatar,
      isLiked: entity.isLiked,
    );
  }
}
