import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

part 'user_entity.freezed.dart';

/// User entity representing a user in the domain layer
/// Pure Dart model with no Flutter dependencies
@freezed
sealed class UserEntity with _$UserEntity {
  const UserEntity._();

  const factory UserEntity({
    required int id,
    required String username,
    String? email,
    String? nickname,
    String? avatar,
    String? backgroundImage,
    String? bio,
    String? phone,
    @Default(0) int followCount,
    @Default(0) int followerCount,
    @Default(0) int likesCount,
    @Default(0) int favoriteCount,
    @Default(0) int videoCount,
    @Default(false) bool isVerified,
    @Default(false) bool isFollowed,
    @Default(true) bool showFavorites,
    @Default(true) bool showLikes,
    @Default(true) bool showFollowing,
    @Default(true) bool showFollowers,
    @Default([]) List<VideoEntity> videos,
    DateTime? birthdate,
    int? gender,
    String? province,
    String? city,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserEntity;

  String? get location {
    if (province?.isNotEmpty == true && city?.isNotEmpty == true) {
      return '$province·$city';
    }
    if (province?.isNotEmpty == true) {
      return province;
    }
    if (city?.isNotEmpty == true) {
      return city;
    }
    return null;
  }
}
