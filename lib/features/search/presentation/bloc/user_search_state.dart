part of 'user_search_bloc.dart';

@freezed
sealed class UserSearchState with _$UserSearchState {
  const factory UserSearchState({
    @Default([]) List<UserEntity> users,
    @Default(false) bool isLoading,
    @Default(false) bool hasReachedMax,
    @Default(1) int currentPage,
    String? errorMessage,
  }) = _UserSearchState;
}
