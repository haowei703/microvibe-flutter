import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// User model for data layer with JSON serialization
/// Extends UserEntity from domain layer
@freezed
sealed class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required int id,
    required String username,
    String? email,
    String? nickname,
    String? avatar,
    @JsonKey(name: 'background_image') String? backgroundImage,
    String? bio,
    String? phone,
    @Default(0) @JsonKey(name: 'follow_count') int followCount,
    @Default(0) @JsonKey(name: 'follower_count') int followerCount,
    @Default(0) @JsonKey(name: 'like_count') int likesCount,
    @Default(0) @JsonKey(name: 'favorite_count') int favoriteCount,
    @Default(0) @JsonKey(name: 'video_count') int videoCount,
    @Default(false) @JsonKey(name: 'is_verified') bool isVerified,
    @Default(true) @JsonKey(name: 'show_favorites') bool showFavorites,
    @Default(true) @JsonKey(name: 'show_likes') bool showLikes,
    @Default(true) @JsonKey(name: 'show_following') bool showFollowing,
    @Default(true) @JsonKey(name: 'show_followers') bool showFollowers,
    @Default(false) @JsonKey(name: 'is_followed') bool isFollowed,
    @Default(1) int status, // 0: 禁用, 1: 正常
    @Default([]) List<VideoModel> videos,
    @JsonKey(name: 'birthday') DateTime? birthdate,
    int? gender,
    String? province,
    String? city,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _UserModel;

  /// Convert from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Convert to domain entity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      username: username,
      email: email,
      nickname: nickname,
      avatar: avatar,
      backgroundImage: backgroundImage,
      bio: bio,
      phone: phone,
      followCount: followCount,
      followerCount: followerCount,
      likesCount: likesCount,
      favoriteCount: favoriteCount,
      videoCount: videoCount,
      isVerified: isVerified,
      showFavorites: showFavorites,
      showLikes: showLikes,
      showFollowing: showFollowing,
      showFollowers: showFollowers,
      isFollowed: isFollowed,
      videos: videos.map((v) => v.toEntity()).toList(),
      birthdate: birthdate,
      gender: gender,
      province: province,
      city: city,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Create from domain entity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      username: entity.username,
      email: entity.email,
      nickname: entity.nickname,
      avatar: entity.avatar,
      backgroundImage: entity.backgroundImage,
      bio: entity.bio,
      phone: entity.phone,
      followCount: entity.followCount,
      followerCount: entity.followerCount,
      likesCount: entity.likesCount,
      favoriteCount: entity.favoriteCount,
      videoCount: entity.videoCount,
      isVerified: entity.isVerified,
      showFavorites: entity.showFavorites,
      showLikes: entity.showLikes,
      showFollowing: entity.showFollowing,
      showFollowers: entity.showFollowers,
      birthdate: entity.birthdate,
      gender: entity.gender,
      province: entity.province,
      city: entity.city,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
