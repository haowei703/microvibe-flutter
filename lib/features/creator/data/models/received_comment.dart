import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';

part 'received_comment.freezed.dart';
part 'received_comment.g.dart';

@freezed
sealed class ReceivedComment with _$ReceivedComment {
  const factory ReceivedComment({
    required int id,
    @JsonKey(name: 'video_id') required int videoId,
    @JsonKey(name: 'video_title') required String videoTitle,
    required UserModel user,
    required String content,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @Default(false) @JsonKey(name: 'is_pinned') bool isPinned,
  }) = _ReceivedComment;

  factory ReceivedComment.fromJson(Map<String, dynamic> json) =>
      _$ReceivedCommentFromJson(json);
}
