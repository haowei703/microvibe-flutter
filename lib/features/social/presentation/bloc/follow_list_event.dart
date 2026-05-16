part of 'follow_list_bloc.dart';

@freezed
sealed class FollowListEvent with _$FollowListEvent {
  const factory FollowListEvent.loadList({
    required int userId,
    required FollowListType type,
    @Default(1) int page,
  }) = _LoadList;

  const factory FollowListEvent.toggleFollow({
    required int userId,
    required bool isFollow,
  }) = _ToggleFollow;

  const factory FollowListEvent.externalFollowChanged({
    required int userId,
    required bool isFollowed,
  }) = _ExternalFollowChanged;
}
