import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_comment_request.freezed.dart';
part 'create_comment_request.g.dart';

/// 创建评论请求
@freezed
sealed class CreateCommentRequest with _$CreateCommentRequest {
  const CreateCommentRequest._();

  const factory CreateCommentRequest({
    @JsonKey(name: 'video_id') required int videoId,
    required String content,
    @JsonKey(name: 'parent_id', includeIfNull: false) int? parentId,
    @JsonKey(name: 'root_id', includeIfNull: false) int? rootId,
    @JsonKey(name: 'reply_to_user_id', includeIfNull: false) int? replyToUserId,
  }) = _CreateCommentRequest;

  factory CreateCommentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateCommentRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() =>
      _$CreateCommentRequestToJson(this as _CreateCommentRequest);
}
