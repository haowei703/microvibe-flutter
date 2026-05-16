import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_entity.freezed.dart';

@freezed
sealed class StoryEntity with _$StoryEntity {
  const factory StoryEntity({
    required String id,
    required String username,
    required String imageUrl,
    @Default(false) bool hasAdd,
  }) = _StoryEntity;
}
