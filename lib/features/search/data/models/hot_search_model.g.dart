// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hot_search_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HotSearchModel _$HotSearchModelFromJson(Map<String, dynamic> json) =>
    _HotSearchModel(
      id: (json['id'] as num).toInt(),
      keyword: json['keyword'] as String,
      searchCount: (json['search_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$HotSearchModelToJson(_HotSearchModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'keyword': instance.keyword,
      'search_count': instance.searchCount,
    };
