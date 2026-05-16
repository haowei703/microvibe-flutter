part of 'upload_video_bloc.dart';

@freezed
sealed class UploadVideoState with _$UploadVideoState {
  const factory UploadVideoState.initial({
    @Default([]) List<CategoryEntity> categories,
    @Default(false) bool isCategoriesLoading,
    VideoUploadDraftEntity? draft,
  }) = _Initial;

  const factory UploadVideoState.uploading({
    @Default([]) List<CategoryEntity> categories,
    VideoUploadDraftEntity? draft,
  }) = _Uploading;

  const factory UploadVideoState.success({
    required VideoEntity video,
    @Default([]) List<CategoryEntity> categories,
    VideoUploadDraftEntity? draft,
  }) = _Success;

  const factory UploadVideoState.failure({
    required String message,
    @Default([]) List<CategoryEntity> categories,
    VideoUploadDraftEntity? draft,
  }) = _Failure;
}
