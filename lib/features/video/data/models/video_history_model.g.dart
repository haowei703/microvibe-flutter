// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoHistoryModel _$VideoHistoryModelFromJson(Map<String, dynamic> json) =>
    _VideoHistoryModel(
      id: (json['id'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      videoId: (json['video_id'] as num).toInt(),
      position: (json['position'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      finished: json['finished'] as bool? ?? false,
      video: json['video'] == null
          ? null
          : VideoModel.fromJson(json['video'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VideoHistoryModelToJson(_VideoHistoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'video_id': instance.videoId,
      'position': instance.position,
      'duration': instance.duration,
      'finished': instance.finished,
      'video': instance.video,
    };
