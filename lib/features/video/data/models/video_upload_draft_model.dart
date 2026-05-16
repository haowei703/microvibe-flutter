import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/video_upload_draft_entity.dart';

part 'video_upload_draft_model.freezed.dart';
part 'video_upload_draft_model.g.dart';

@freezed
sealed class VideoUploadDraftModel with _$VideoUploadDraftModel {
  const VideoUploadDraftModel._();

  const factory VideoUploadDraftModel({
    String? videoPath,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
    DateTime? savedAt,
  }) = _VideoUploadDraftModel;

  factory VideoUploadDraftModel.fromJson(Map<String, dynamic> json) =>
      _$VideoUploadDraftModelFromJson(json);

  factory VideoUploadDraftModel.fromEntity(VideoUploadDraftEntity entity) {
    return VideoUploadDraftModel(
      videoPath: entity.videoPath,
      title: entity.title,
      description: entity.description,
      categoryId: entity.categoryId,
      tags: entity.tags,
      isPublic: entity.isPublic,
      allowComment: entity.allowComment,
      savedAt: entity.savedAt,
    );
  }

  VideoUploadDraftEntity toEntity() {
    return VideoUploadDraftEntity(
      videoPath: videoPath,
      title: title,
      description: description,
      categoryId: categoryId,
      tags: tags,
      isPublic: isPublic,
      allowComment: allowComment,
      savedAt: savedAt,
    );
  }
}
