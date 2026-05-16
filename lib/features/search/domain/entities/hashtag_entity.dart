import 'package:freezed_annotation/freezed_annotation.dart';

part 'hashtag_entity.freezed.dart';

@freezed
sealed class HashtagEntity with _$HashtagEntity {
  const factory HashtagEntity({
    required int id,
    required String name,
    String? description,
    required int viewCount,
    required int videoCount,
  }) = _HashtagEntity;
}
