import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/comment/data/datasources/comment_remote_datasource.dart';
import 'package:microvibe/features/comment/data/models/create_comment_request.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/comment/domain/repositories/comment_repository.dart';

/// 评论仓储实现
@LazySingleton(as: CommentRepository)
class CommentRepositoryImpl implements CommentRepository {
  final CommentRemoteDataSource remoteDataSource;

  CommentRepositoryImpl({required this.remoteDataSource});

  @override
  Task<Either<Failure, PageData<CommentEntity>>> getVideoComments({
    required int videoId,
    int page = 1,
    int pageSize = 20,
  }) {
    return remoteDataSource
        .getVideoComments(videoId: videoId, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData<CommentEntity>(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<CommentEntity>>> getCommentReplies({
    required int commentId,
    int page = 1,
    int pageSize = 20,
  }) {
    return remoteDataSource
        .getCommentReplies(commentId: commentId, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData<CommentEntity>(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, CommentEntity>> getCommentDetail({
    required int commentId,
  }) {
    return remoteDataSource
        .getCommentDetail(commentId: commentId)
        .map((either) => either.map((model) => model.toEntity()));
  }

  @override
  Task<Either<Failure, CommentEntity>> createComment({
    required int videoId,
    required String content,
    int? parentId,
    int? rootId,
    int? replyToUserId,
  }) {
    return Task(() async {
      final request = CreateCommentRequest(
        videoId: videoId,
        content: content,
        parentId: parentId,
        rootId: rootId,
        replyToUserId: replyToUserId,
      );

      final result = await remoteDataSource
          .createComment(request: request)
          .run();
      return result.map((model) => model.toEntity());
    });
  }

  @override
  Task<Either<Failure, void>> deleteComment({required int commentId}) {
    return remoteDataSource.deleteComment(commentId: commentId);
  }
}
