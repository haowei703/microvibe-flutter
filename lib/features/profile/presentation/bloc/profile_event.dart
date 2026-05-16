part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.loadProfile({required int userId}) = _LoadProfile;
  const factory ProfileEvent.loadProfileWithUser({required UserEntity user}) =
      _LoadProfileWithUser;
  const factory ProfileEvent.refresh() = _Refresh;
  const factory ProfileEvent.tabChanged(int index) = _TabChanged;
  const factory ProfileEvent.toggleFollow({
    required int userId,
    required bool isFollow,
  }) = _ToggleFollow;
  const factory ProfileEvent.updateProfile({
    String? nickname,
    String? bio,
    String? avatar,
    String? backgroundImage,
    int? gender,
    DateTime? birthdate,
    String? province,
    String? city,
  }) = _UpdateProfile;
  const factory ProfileEvent.updatePrivacy({
    bool? showFavorites,
    bool? showLikes,
    bool? showFollowing,
    bool? showFollowers,
  }) = _UpdatePrivacy;
  const factory ProfileEvent.updateAvatar() = _UpdateAvatar;
  const factory ProfileEvent.updateBackgroundImage() = _UpdateBackgroundImage;
}
