import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/search/domain/entities/hashtag_entity.dart';

part 'hashtag_model.freezed.dart';
part 'hashtag_model.g.dart';

@freezed
sealed class HashtagModel with _$HashtagModel {
  const HashtagModel._();

  const factory HashtagModel({
    required int id,
    required String name,
    String? description,
    @Default(0) @JsonKey(name: 'view_count') int viewCount,
    @Default(0) @JsonKey(name: 'video_count') int videoCount,
  }) = _HashtagModel;

  factory HashtagModel.fromJson(Map<String, dynamic> json) =>
      _$HashtagModelFromJson(json);

  HashtagEntity toEntity() {
    return HashtagEntity(
      id: id,
      name: name,
      description: description,
      viewCount: viewCount,
      videoCount: videoCount,
    );
  }
}
