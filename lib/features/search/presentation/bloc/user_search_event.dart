part of 'user_search_bloc.dart';

@freezed
sealed class UserSearchEvent with _$UserSearchEvent {
  const factory UserSearchEvent.search({required String keyword}) = _Search;
  const factory UserSearchEvent.loadNextPage() = _LoadNextPage;
}
