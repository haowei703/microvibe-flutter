// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hashtag_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HashtagModel _$HashtagModelFromJson(Map<String, dynamic> json) =>
    _HashtagModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
      viewCount: (json['view_count'] as num?)?.toInt() ?? 0,
      videoCount: (json['video_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$HashtagModelToJson(_HashtagModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'view_count': instance.viewCount,
      'video_count': instance.videoCount,
    };
