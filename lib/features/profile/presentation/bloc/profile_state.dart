part of 'profile_bloc.dart';

enum ProfileStatus { initial, loading, success, failure }

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(ProfileStatus.initial) ProfileStatus status,
    UserEntity? user,
    @Default(0) int currentTabIndex,
    String? errorMessage,
  }) = _ProfileState;

  factory ProfileState.initial() => const ProfileState();
}
