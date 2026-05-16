import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

part 'video_model.freezed.dart';
part 'video_model.g.dart';

/// 视频中内嵌的简化用户信息
@freezed
sealed class VideoUserModel with _$VideoUserModel {
  const VideoUserModel._();

  const factory VideoUserModel({
    required int id,
    @Default('') String nickname,
    @Default('') String? avatar,
    @JsonKey(name: 'is_followed') @Default(false) bool isFollowed,
  }) = _VideoUserModel;

  factory VideoUserModel.fromJson(Map<String, dynamic> json) =>
      _$VideoUserModelFromJson(json);

  UserEntity toEntity() => UserEntity(
    id: id,
    username: nickname,
    email: '',
    nickname: nickname,
    avatar: avatar,
    isFollowed: isFollowed,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}

/// 视频数据模型 - Data Layer
/// 对应 microvibe-go Video schema，包含 toEntity() 转换方法
@freezed
sealed class VideoModel with _$VideoModel {
  const VideoModel._();

  const factory VideoModel({
    required int id,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'user_id') required int userId,
    @Default('未命名视频') String title,
    @Default('') String description,
    @JsonKey(name: 'cover_url') @Default('') String coverUrl,
    @JsonKey(name: 'video_url') @Default('') String videoUrl,
    @Default(0) int duration,
    @Default(0) int width,
    @Default(0) int height,
    @JsonKey(name: 'file_size') @Default(0) int fileSize,
    @JsonKey(name: 'category_id') @Default(0) int categoryId,
    @Default('') String tags,
    @JsonKey(name: 'play_count') @Default(0) int playCount,
    @JsonKey(name: 'like_count') @Default(0) int likeCount,
    @JsonKey(name: 'comment_count') @Default(0) int commentCount,
    @JsonKey(name: 'share_count') @Default(0) int shareCount,
    @JsonKey(name: 'favorite_count') @Default(0) int favoriteCount,
    @JsonKey(name: 'hot_score') @Default(0.0) double hotScore,
    @JsonKey(name: 'quality_score') @Default(0.0) double qualityScore,
    @Default(0) int status,
    @JsonKey(name: 'is_public') @Default(true) bool isPublic,
    @JsonKey(name: 'allow_comment') @Default(true) bool allowComment,
    @JsonKey(name: 'is_top') @Default(false) bool isTop,
    @JsonKey(name: 'published_at') DateTime? publishedAt,
    VideoUserModel? user,
    @JsonKey(name: 'is_liked') @Default(false) bool isLiked,
    @JsonKey(name: 'is_favorited') @Default(false) bool isFavorited,
  }) = _VideoModel;

  factory VideoModel.fromJson(Map<String, dynamic> json) =>
      _$VideoModelFromJson(json);

  /// 转换为领域实体
  VideoEntity toEntity() {
    return VideoEntity(
      id: id,
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
      userId: userId,
      title: title,
      description: description,
      coverUrl: coverUrl,
      videoUrl: videoUrl,
      duration: duration,
      width: width,
      height: height,
      fileSize: fileSize,
      categoryId: categoryId,
      tags: tags,
      playCount: playCount,
      likeCount: likeCount,
      commentCount: commentCount,
      shareCount: shareCount,
      favoriteCount: favoriteCount,
      hotScore: hotScore,
      qualityScore: qualityScore,
      status: VideoStatus.values.firstWhere(
        (s) => s.index == status,
        orElse: () => VideoStatus.published,
      ),
      isPublic: isPublic,
      allowComment: allowComment,
      isTop: isTop,
      publishedAt: publishedAt,
      user: user?.toEntity(),
      isLiked: isLiked,
      isFavorited: isFavorited,
      isFollowing: user?.isFollowed ?? false,
    );
  }
}
