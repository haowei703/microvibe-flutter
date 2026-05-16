import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'hashtag_entity.dart';

part 'search_response_entity.freezed.dart';

@freezed
sealed class UserWithVideosEntity with _$UserWithVideosEntity {
  const factory UserWithVideosEntity({
    required UserEntity user,
    @Default([]) List<VideoEntity> videos,
  }) = _UserWithVideosEntity;
}

@freezed
sealed class SearchResponseEntity with _$SearchResponseEntity {
  const factory SearchResponseEntity({
    @Default([]) List<VideoEntity> videos,
    @Default([]) List<UserEntity> users,
    @Default([]) List<HashtagEntity> hashtags,
    UserWithVideosEntity? bestMatchUser,
    required int total,
    required int page,
    required int pageSize,
  }) = _SearchResponseEntity;
}
