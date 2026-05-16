part of 'follow_list_bloc.dart';

@freezed
sealed class FollowListState with _$FollowListState {
  const factory FollowListState({
    required PagingState<int, UserFollowEntity> pagingState,
    String? errorMessage,
  }) = _FollowListState;

  factory FollowListState.initial() => FollowListState(
    pagingState: PagingState<int, UserFollowEntity>(
      pages: [],
      keys: [],
      hasNextPage: true,
      isLoading: false,
    ),
  );
}
