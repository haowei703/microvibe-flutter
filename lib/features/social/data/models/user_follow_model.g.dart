// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_follow_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserFollowModel _$UserFollowModelFromJson(Map<String, dynamic> json) =>
    _UserFollowModel(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      nickname: json['nickname'] as String,
      avatar: json['avatar'] as String?,
      introduction: json['introduction'] as String?,
      isFollowed: json['is_followed'] as bool? ?? false,
    );

Map<String, dynamic> _$UserFollowModelToJson(_UserFollowModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'introduction': instance.introduction,
      'is_followed': instance.isFollowed,
    };
