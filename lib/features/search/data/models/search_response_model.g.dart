// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserWithVideosModel _$UserWithVideosModelFromJson(Map<String, dynamic> json) =>
    _UserWithVideosModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      videos:
          (json['videos'] as List<dynamic>?)
              ?.map((e) => VideoModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$UserWithVideosModelToJson(
  _UserWithVideosModel instance,
) => <String, dynamic>{'user': instance.user, 'videos': instance.videos};

_SearchResponseModel _$SearchResponseModelFromJson(Map<String, dynamic> json) =>
    _SearchResponseModel(
      videos:
          (json['videos'] as List<dynamic>?)
              ?.map((e) => VideoModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      users:
          (json['users'] as List<dynamic>?)
              ?.map((e) => UserModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      hashtags:
          (json['hashtags'] as List<dynamic>?)
              ?.map((e) => HashtagModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      bestMatchUser: json['best_match_user'] == null
          ? null
          : UserWithVideosModel.fromJson(
              json['best_match_user'] as Map<String, dynamic>,
            ),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['page_size'] as num).toInt(),
    );

Map<String, dynamic> _$SearchResponseModelToJson(
  _SearchResponseModel instance,
) => <String, dynamic>{
  'videos': instance.videos,
  'users': instance.users,
  'hashtags': instance.hashtags,
  'best_match_user': instance.bestMatchUser,
  'total': instance.total,
  'page': instance.page,
  'page_size': instance.pageSize,
};
