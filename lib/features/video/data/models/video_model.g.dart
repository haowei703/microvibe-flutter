// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoUserModel _$VideoUserModelFromJson(Map<String, dynamic> json) =>
    _VideoUserModel(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String? ?? '',
      avatar: json['avatar'] as String? ?? '',
      isFollowed: json['is_followed'] as bool? ?? false,
    );

Map<String, dynamic> _$VideoUserModelToJson(_VideoUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'is_followed': instance.isFollowed,
    };

_VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => _VideoModel(
  id: (json['id'] as num).toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  userId: (json['user_id'] as num).toInt(),
  title: json['title'] as String? ?? '未命名视频',
  description: json['description'] as String? ?? '',
  coverUrl: json['cover_url'] as String? ?? '',
  videoUrl: json['video_url'] as String? ?? '',
  duration: (json['duration'] as num?)?.toInt() ?? 0,
  width: (json['width'] as num?)?.toInt() ?? 0,
  height: (json['height'] as num?)?.toInt() ?? 0,
  fileSize: (json['file_size'] as num?)?.toInt() ?? 0,
  categoryId: (json['category_id'] as num?)?.toInt() ?? 0,
  tags: json['tags'] as String? ?? '',
  playCount: (json['play_count'] as num?)?.toInt() ?? 0,
  likeCount: (json['like_count'] as num?)?.toInt() ?? 0,
  commentCount: (json['comment_count'] as num?)?.toInt() ?? 0,
  shareCount: (json['share_count'] as num?)?.toInt() ?? 0,
  favoriteCount: (json['favorite_count'] as num?)?.toInt() ?? 0,
  hotScore: (json['hot_score'] as num?)?.toDouble() ?? 0.0,
  qualityScore: (json['quality_score'] as num?)?.toDouble() ?? 0.0,
  status: (json['status'] as num?)?.toInt() ?? 0,
  isPublic: json['is_public'] as bool? ?? true,
  allowComment: json['allow_comment'] as bool? ?? true,
  isTop: json['is_top'] as bool? ?? false,
  publishedAt: json['published_at'] == null
      ? null
      : DateTime.parse(json['published_at'] as String),
  user: json['user'] == null
      ? null
      : VideoUserModel.fromJson(json['user'] as Map<String, dynamic>),
  isLiked: json['is_liked'] as bool? ?? false,
  isFavorited: json['is_favorited'] as bool? ?? false,
);

Map<String, dynamic> _$VideoModelToJson(_VideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'user_id': instance.userId,
      'title': instance.title,
      'description': instance.description,
      'cover_url': instance.coverUrl,
      'video_url': instance.videoUrl,
      'duration': instance.duration,
      'width': instance.width,
      'height': instance.height,
      'file_size': instance.fileSize,
      'category_id': instance.categoryId,
      'tags': instance.tags,
      'play_count': instance.playCount,
      'like_count': instance.likeCount,
      'comment_count': instance.commentCount,
      'share_count': instance.shareCount,
      'favorite_count': instance.favoriteCount,
      'hot_score': instance.hotScore,
      'quality_score': instance.qualityScore,
      'status': instance.status,
      'is_public': instance.isPublic,
      'allow_comment': instance.allowComment,
      'is_top': instance.isTop,
      'published_at': instance.publishedAt?.toIso8601String(),
      'user': instance.user,
      'is_liked': instance.isLiked,
      'is_favorited': instance.isFavorited,
    };
