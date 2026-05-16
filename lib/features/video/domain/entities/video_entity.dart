import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/video/domain/entities/category_entity.dart';

part 'video_entity.freezed.dart';

enum VideoStatus {
  @JsonValue(0)
  reviewing, // 审核中
  @JsonValue(1)
  published, // 已发布
  @JsonValue(2)
  rejected, // 不通过
  @JsonValue(3)
  removed, // 下架
}

@freezed
sealed class VideoEntity with _$VideoEntity {
  const factory VideoEntity({
    required int id,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int userId,
    required String title,
    required String description,
    required String coverUrl,
    required String videoUrl,
    required int duration, // 视频时长（秒）
    required int width, // 视频宽度
    required int height, // 视频高度
    required int fileSize, // 文件大小（字节）
    required int categoryId,
    required String tags, // 标签（逗号分隔）
    required int playCount, // 播放数
    required int likeCount, // 点赞数
    required int commentCount, // 评论数
    required int shareCount, // 分享数
    required int favoriteCount, // 收藏数
    required double hotScore, // 热度分数
    required double qualityScore, // 质量分数
    required VideoStatus status, // 状态
    required bool isPublic, // 是否公开
    required bool allowComment, // 是否允许评论
    @Default(false) bool isTop, // 是否置顶
    DateTime? publishedAt, // 发布时间
    UserEntity? user, // 关联用户
    CategoryEntity? category, // 关联分类
    @Default(false) bool isLiked, // 当前用户是否点赞（客户端状态）
    @Default(false) bool isFavorited, // 当前用户是否收藏（客户端状态）
    @Default(false) bool isFollowing, // 当前用户是否关注作者（客户端状态）
  }) = _VideoEntity;
}
