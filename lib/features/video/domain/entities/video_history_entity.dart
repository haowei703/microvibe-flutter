import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

part 'video_history_entity.freezed.dart';

@freezed
sealed class VideoHistoryEntity with _$VideoHistoryEntity {
  const factory VideoHistoryEntity({
    required int id,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int videoId,
    required int position,
    required int duration,
    @Default(false) bool finished,
    VideoEntity? video,
  }) = _VideoHistoryEntity;
}
