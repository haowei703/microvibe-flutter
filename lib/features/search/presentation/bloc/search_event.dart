part of 'search_bloc.dart';

@freezed
sealed class SearchEvent with _$SearchEvent {
  // Initialization & Common
  const factory SearchEvent.loadInitialData() = _LoadInitialData;
  const factory SearchEvent.clearHistory() = _ClearHistory;

  // Suggestions
  const factory SearchEvent.getSuggestions({required String keyword}) =
      _GetSuggestions;

  // Comprehensive Search
  const factory SearchEvent.searchAll({
    required String keyword,
    @Default('all') String type,
    @Default(1) int page,
  }) = _SearchAll;

  // Specific searches with pagination
  const factory SearchEvent.searchVideos({
    required String keyword,
    required int page,
  }) = _SearchVideos;

  const factory SearchEvent.searchUsers({
    required String keyword,
    required int page,
  }) = _SearchUsers;

  const factory SearchEvent.searchHashtags({
    required String keyword,
    required int page,
  }) = _SearchHashtags;
}
