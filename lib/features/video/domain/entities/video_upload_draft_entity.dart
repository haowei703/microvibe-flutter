import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_upload_draft_entity.freezed.dart';

@freezed
sealed class VideoUploadDraftEntity with _$VideoUploadDraftEntity {
  const factory VideoUploadDraftEntity({
    String? videoPath,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
    DateTime? savedAt,
  }) = _VideoUploadDraftEntity;
}
