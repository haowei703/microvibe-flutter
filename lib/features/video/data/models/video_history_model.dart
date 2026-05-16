import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/video/domain/entities/video_history_entity.dart';

part 'video_history_model.freezed.dart';
part 'video_history_model.g.dart';

@freezed
sealed class VideoHistoryModel with _$VideoHistoryModel {
  const VideoHistoryModel._();

  const factory VideoHistoryModel({
    required int id,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'video_id') required int videoId,
    required int position,
    required int duration,
    @Default(false) bool finished,
    VideoModel? video,
  }) = _VideoHistoryModel;

  factory VideoHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$VideoHistoryModelFromJson(json);

  VideoHistoryEntity toEntity() {
    return VideoHistoryEntity(
      id: id,
      createdAt: createdAt,
      updatedAt: updatedAt,
      videoId: videoId,
      position: position,
      duration: duration,
      finished: finished,
      video: video?.toEntity(),
    );
  }
}
