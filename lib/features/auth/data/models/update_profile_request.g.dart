// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProfileRequest _$UpdateProfileRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProfileRequest(
  nickname: json['nickname'] as String?,
  bio: json['bio'] as String?,
  avatar: json['avatar'] as String?,
  backgroundImage: json['background_image'] as String?,
  gender: (json['gender'] as num?)?.toInt(),
  birthdate: json['birthday'] == null
      ? null
      : DateTime.parse(json['birthday'] as String),
  province: json['province'] as String?,
  city: json['city'] as String?,
  showFavorites: json['show_favorites'] as bool?,
  showLikes: json['show_likes'] as bool?,
  showFollowing: json['show_following'] as bool?,
  showFollowers: json['show_followers'] as bool?,
);

Map<String, dynamic> _$UpdateProfileRequestToJson(
  _UpdateProfileRequest instance,
) => <String, dynamic>{
  'nickname': ?instance.nickname,
  'bio': ?instance.bio,
  'avatar': ?instance.avatar,
  'background_image': ?instance.backgroundImage,
  'gender': ?instance.gender,
  'birthday': ?instance.birthdate?.toIso8601String(),
  'province': ?instance.province,
  'city': ?instance.city,
  'show_favorites': ?instance.showFavorites,
  'show_likes': ?instance.showLikes,
  'show_following': ?instance.showFollowing,
  'show_followers': ?instance.showFollowers,
};
