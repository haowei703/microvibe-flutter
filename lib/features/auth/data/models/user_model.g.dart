// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
  email: json['email'] as String?,
  nickname: json['nickname'] as String?,
  avatar: json['avatar'] as String?,
  backgroundImage: json['background_image'] as String?,
  bio: json['bio'] as String?,
  phone: json['phone'] as String?,
  followCount: (json['follow_count'] as num?)?.toInt() ?? 0,
  followerCount: (json['follower_count'] as num?)?.toInt() ?? 0,
  likesCount: (json['like_count'] as num?)?.toInt() ?? 0,
  favoriteCount: (json['favorite_count'] as num?)?.toInt() ?? 0,
  videoCount: (json['video_count'] as num?)?.toInt() ?? 0,
  isVerified: json['is_verified'] as bool? ?? false,
  showFavorites: json['show_favorites'] as bool? ?? true,
  showLikes: json['show_likes'] as bool? ?? true,
  showFollowing: json['show_following'] as bool? ?? true,
  showFollowers: json['show_followers'] as bool? ?? true,
  isFollowed: json['is_followed'] as bool? ?? false,
  status: (json['status'] as num?)?.toInt() ?? 1,
  videos:
      (json['videos'] as List<dynamic>?)
          ?.map((e) => VideoModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  birthdate: json['birthday'] == null
      ? null
      : DateTime.parse(json['birthday'] as String),
  gender: (json['gender'] as num?)?.toInt(),
  province: json['province'] as String?,
  city: json['city'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'background_image': instance.backgroundImage,
      'bio': instance.bio,
      'phone': instance.phone,
      'follow_count': instance.followCount,
      'follower_count': instance.followerCount,
      'like_count': instance.likesCount,
      'favorite_count': instance.favoriteCount,
      'video_count': instance.videoCount,
      'is_verified': instance.isVerified,
      'show_favorites': instance.showFavorites,
      'show_likes': instance.showLikes,
      'show_following': instance.showFollowing,
      'show_followers': instance.showFollowers,
      'is_followed': instance.isFollowed,
      'status': instance.status,
      'videos': instance.videos,
      'birthday': instance.birthdate?.toIso8601String(),
      'gender': instance.gender,
      'province': instance.province,
      'city': instance.city,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
