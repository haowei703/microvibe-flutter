// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_upload_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoUploadDraftModel _$VideoUploadDraftModelFromJson(
  Map<String, dynamic> json,
) => _VideoUploadDraftModel(
  videoPath: json['videoPath'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  categoryId: (json['categoryId'] as num?)?.toInt(),
  tags: json['tags'] as String?,
  isPublic: json['isPublic'] as bool?,
  allowComment: json['allowComment'] as bool?,
  savedAt: json['savedAt'] == null
      ? null
      : DateTime.parse(json['savedAt'] as String),
);

Map<String, dynamic> _$VideoUploadDraftModelToJson(
  _VideoUploadDraftModel instance,
) => <String, dynamic>{
  'videoPath': instance.videoPath,
  'title': instance.title,
  'description': instance.description,
  'categoryId': instance.categoryId,
  'tags': instance.tags,
  'isPublic': instance.isPublic,
  'allowComment': instance.allowComment,
  'savedAt': instance.savedAt?.toIso8601String(),
};
