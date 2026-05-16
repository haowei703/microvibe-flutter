part of 'search_bloc.dart';

@freezed
sealed class SearchState with _$SearchState {
  const factory SearchState({
    // Initial/Default data
    @Default([]) List<HotSearchEntity> hotSearches,
    @Default([]) List<SearchHistoryEntity> searchHistory,
    @Default([]) List<String> suggestions,

    // Search Result (Comprehensive)
    SearchResponseEntity? searchResponse,

    // Specific search results (with pagination)
    @Default([]) List<VideoEntity> videos,
    @Default(false) bool hasReachedMaxVideos,

    @Default([]) List<UserEntity> users,
    @Default(false) bool hasReachedMaxUsers,

    @Default([]) List<HashtagEntity> hashtags,
    @Default(false) bool hasReachedMaxHashtags,

    // UI Status
    @Default(false) bool isLoading,
    @Default(false) bool isSuggestionsLoading,
    String? errorMessage,
  }) = _SearchState;
}
