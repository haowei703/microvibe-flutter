part of 'upload_video_bloc.dart';

@freezed
sealed class UploadVideoEvent with _$UploadVideoEvent {
  const factory UploadVideoEvent.uploadRequested({
    String? filePath,
    Uint8List? fileBytes,
    String? fileName,
    String? coverPath,
    Uint8List? coverBytes,
    String? coverName,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
  }) = _UploadRequested;

  const factory UploadVideoEvent.categoriesRequested() = _CategoriesRequested;

  const factory UploadVideoEvent.draftSaved(VideoUploadDraftEntity draft) =
      _DraftSaved;

  const factory UploadVideoEvent.draftRequested() = _DraftRequested;

  const factory UploadVideoEvent.draftCleared() = _DraftCleared;
}
