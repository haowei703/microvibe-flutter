import 'package:freezed_annotation/freezed_annotation.dart';

part 'creator_video.freezed.dart';
part 'creator_video.g.dart';

@freezed
sealed class CreatorVideo with _$CreatorVideo {
  const factory CreatorVideo({
    required int id,
    required String title,
    @JsonKey(name: 'cover_url') required String coverUrl,
    required int status, // 1:正常, 2:审核中, 3:违规
    @JsonKey(name: 'play_count') required int playCount,
    @JsonKey(name: 'like_count') required int likeCount,
    @JsonKey(name: 'allow_comment') required bool allowComment,
    @JsonKey(name: 'is_public') required bool isPublic,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _CreatorVideo;

  factory CreatorVideo.fromJson(Map<String, dynamic> json) =>
      _$CreatorVideoFromJson(json);
}
