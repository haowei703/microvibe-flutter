// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_video_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatorVideoListResponse _$CreatorVideoListResponseFromJson(
  Map<String, dynamic> json,
) => _CreatorVideoListResponse(
  list: (json['list'] as List<dynamic>)
      .map((e) => CreatorVideo.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['page_size'] as num).toInt(),
);

Map<String, dynamic> _$CreatorVideoListResponseToJson(
  _CreatorVideoListResponse instance,
) => <String, dynamic>{
  'list': instance.list,
  'total': instance.total,
  'page': instance.page,
  'page_size': instance.pageSize,
};
