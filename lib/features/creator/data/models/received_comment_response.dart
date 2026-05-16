import 'package:freezed_annotation/freezed_annotation.dart';
import 'received_comment.dart';

part 'received_comment_response.freezed.dart';
part 'received_comment_response.g.dart';

@freezed
sealed class ReceivedCommentListResponse with _$ReceivedCommentListResponse {
  const factory ReceivedCommentListResponse({
    required List<ReceivedComment> list,
    required int total,
    required int page,
    @JsonKey(name: 'page_size') required int pageSize,
  }) = _ReceivedCommentListResponse;

  factory ReceivedCommentListResponse.fromJson(Map<String, dynamic> json) =>
      _$ReceivedCommentListResponseFromJson(json);
}
