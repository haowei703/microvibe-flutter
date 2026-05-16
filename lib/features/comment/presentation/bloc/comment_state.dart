part of 'comment_bloc.dart';

@freezed
sealed class CommentState with _$CommentState {
  const factory CommentState({
    @Default(CommentBlocStatus.initial) CommentBlocStatus status,
    @Default([]) List<CommentEntity> comments,
    String? errorMessage,
    @Default(false) bool hasMore,
    @Default(1) int currentPage,
  }) = _CommentState;
}

enum CommentBlocStatus { initial, loading, success, failure, posting }
