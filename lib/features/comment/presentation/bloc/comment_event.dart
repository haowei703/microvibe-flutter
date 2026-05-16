part of 'comment_bloc.dart';

@freezed
sealed class CommentEvent with _$CommentEvent {
  const factory CommentEvent.fetchComments({
    required int videoId,
    @Default(false) bool isRefresh,
  }) = _FetchComments;
  const factory CommentEvent.postComment({
    required int videoId,
    required String content,
    int? parentId,
    int? replyToUserId,
  }) = _PostComment;
  const factory CommentEvent.likeComment({required int commentId}) =
      _LikeComment;
  const factory CommentEvent.fetchReplies({
    required int commentId,
    @Default(1) int page,
    @Default(3) int pageSize,
  }) = _FetchReplies;
}
