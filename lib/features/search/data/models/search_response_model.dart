import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:microvibe/features/search/data/models/hashtag_model.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/search/domain/entities/search_response_entity.dart';

part 'search_response_model.freezed.dart';
part 'search_response_model.g.dart';

@freezed
sealed class UserWithVideosModel with _$UserWithVideosModel {
  const UserWithVideosModel._();
  const factory UserWithVideosModel({
    required UserModel user,
    @Default([]) List<VideoModel> videos,
  }) = _UserWithVideosModel;

  factory UserWithVideosModel.fromJson(Map<String, dynamic> json) =>
      _$UserWithVideosModelFromJson(json);

  UserWithVideosEntity toEntity() {
    return UserWithVideosEntity(
      user: user.toEntity(),
      videos: videos.map((e) => e.toEntity()).toList(),
    );
  }
}

@freezed
sealed class SearchResponseModel with _$SearchResponseModel {
  const SearchResponseModel._();

  const factory SearchResponseModel({
    @Default([]) List<VideoModel> videos,
    @Default([]) List<UserModel> users,
    @Default([]) List<HashtagModel> hashtags,
    @JsonKey(name: 'best_match_user') UserWithVideosModel? bestMatchUser,
    required int total,
    required int page,
    @JsonKey(name: 'page_size') required int pageSize,
  }) = _SearchResponseModel;

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseModelFromJson(json);

  SearchResponseEntity toEntity() {
    return SearchResponseEntity(
      videos: videos.map((e) => e.toEntity()).toList(),
      users: users.map((e) => e.toEntity()).toList(),
      hashtags: hashtags.map((e) => e.toEntity()).toList(),
      bestMatchUser: bestMatchUser?.toEntity(),
      total: total,
      page: page,
      pageSize: pageSize,
    );
  }
}
