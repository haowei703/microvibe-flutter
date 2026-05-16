part of 'creator_cubit.dart';

@freezed
sealed class CreatorState with _$CreatorState {
  const factory CreatorState({
    @Default(CreatorSection.dashboard) CreatorSection currentSection,
    @Default(true) bool isLoading,
    String? errorMessage,
    CreatorStats? stats,
    @Default([]) List<CreatorTrendingData> trendingData,
    @Default([]) List<VideoModel> myVideos,
    @Default([]) List<CommentModel> receivedComments,
    @Default([]) List<CategoryModel> categories,
    int? videoStatusFilter,

    // Pagination
    @Default(1) int myVideosPage,
    @Default(true) bool myVideosHasMore,
    @Default(false) bool myVideosIsLoadingMore,

    // Upload state
    @Default(false) bool isUploading,
    @Default(0.0) double uploadProgress,
    String? uploadError,
    bool? uploadSuccess,
  }) = _CreatorState;
}
