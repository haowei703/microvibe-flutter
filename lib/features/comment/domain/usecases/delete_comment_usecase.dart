import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/comment/domain/repositories/comment_repository.dart';

/// 删除评论用例
class DeleteCommentUseCase implements UseCase<void, DeleteCommentParams> {
  final CommentRepository repository;

  DeleteCommentUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(DeleteCommentParams params) {
    return repository.deleteComment(commentId: params.commentId);
  }
}

/// 删除评论参数
class DeleteCommentParams extends Equatable {
  final int commentId;

  const DeleteCommentParams({required this.commentId});

  @override
  List<Object?> get props => [commentId];
}
