// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visitor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VisitorModel _$VisitorModelFromJson(Map<String, dynamic> json) =>
    _VisitorModel(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String? ?? '',
      avatar: json['avatar'] as String?,
      visitTime: json['visit_time'] as String?,
      isFollowed: json['is_followed'] as bool? ?? false,
    );

Map<String, dynamic> _$VisitorModelToJson(_VisitorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'visit_time': instance.visitTime,
      'is_followed': instance.isFollowed,
    };
