// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchHistoryModel _$SearchHistoryModelFromJson(Map<String, dynamic> json) =>
    _SearchHistoryModel(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      keyword: json['keyword'] as String,
      category: json['category'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SearchHistoryModelToJson(_SearchHistoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'keyword': instance.keyword,
      'category': instance.category,
      'created_at': instance.createdAt.toIso8601String(),
    };
