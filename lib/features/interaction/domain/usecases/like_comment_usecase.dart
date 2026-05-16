import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/interaction/domain/repositories/interaction_repository.dart';
import 'package:dartz/dartz.dart';

/// 点赞/取消点赞评论用例
@injectable
class LikeCommentUseCase implements UseCase<void, LikeCommentParams> {
  final InteractionRepository _repository;

  LikeCommentUseCase(this._repository);

  @override
  Task<Either<Failure, void>> call(LikeCommentParams params) {
    return params.isLike
        ? _repository.likeComment(params.commentId)
        : _repository.unlikeComment(params.commentId);
  }
}

class LikeCommentParams extends Equatable {
  final int commentId;
  final bool isLike;

  const LikeCommentParams({required this.commentId, required this.isLike});

  @override
  List<Object> get props => [commentId, isLike];
}
