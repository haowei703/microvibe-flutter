import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/comment/domain/repositories/comment_repository.dart';

/// 获取评论回复用例
@injectable
class GetCommentRepliesUseCase
    implements UseCase<PageData<CommentEntity>, GetCommentRepliesParams> {
  final CommentRepository repository;

  GetCommentRepliesUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<CommentEntity>>> call(
    GetCommentRepliesParams params,
  ) {
    return repository.getCommentReplies(
      commentId: params.commentId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

/// 获取评论回复参数
class GetCommentRepliesParams extends Equatable {
  final int commentId;
  final int page;
  final int pageSize;

  const GetCommentRepliesParams({
    required this.commentId,
    this.page = 1,
    this.pageSize = 20,
  });

  @override
  List<Object?> get props => [commentId, page, pageSize];
}
