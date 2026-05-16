import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request.freezed.dart';
part 'update_profile_request.g.dart';

@Freezed(toJson: true, fromJson: true)
sealed class UpdateProfileRequest with _$UpdateProfileRequest {
  const UpdateProfileRequest._();

  @JsonSerializable(includeIfNull: false)
  const factory UpdateProfileRequest({
    String? nickname,
    String? bio,
    String? avatar,
    @JsonKey(name: 'background_image') String? backgroundImage,
    int? gender,
    @JsonKey(name: 'birthday') DateTime? birthdate,
    String? province,
    String? city,
    @JsonKey(name: 'show_favorites') bool? showFavorites,
    @JsonKey(name: 'show_likes') bool? showLikes,
    @JsonKey(name: 'show_following') bool? showFollowing,
    @JsonKey(name: 'show_followers') bool? showFollowers,
  }) = _UpdateProfileRequest;

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);
}
