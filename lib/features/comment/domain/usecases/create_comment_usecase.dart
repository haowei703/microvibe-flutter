import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/comment/domain/repositories/comment_repository.dart';

/// 创建评论用例
@injectable
class CreateCommentUseCase
    implements UseCase<CommentEntity, CreateCommentParams> {
  final CommentRepository repository;

  CreateCommentUseCase(this.repository);

  @override
  Task<Either<Failure, CommentEntity>> call(CreateCommentParams params) {
    return repository.createComment(
      videoId: params.videoId,
      content: params.content,
      parentId: params.parentId,
      rootId: params.rootId,
      replyToUserId: params.replyToUserId,
    );
  }
}

/// 创建评论参数
class CreateCommentParams extends Equatable {
  final int videoId;
  final String content;
  final int? parentId;
  final int? rootId;
  final int? replyToUserId;

  const CreateCommentParams({
    required this.videoId,
    required this.content,
    this.parentId,
    this.rootId,
    this.replyToUserId,
  });

  @override
  List<Object?> get props => [
    videoId,
    content,
    parentId,
    rootId,
    replyToUserId,
  ];
}
