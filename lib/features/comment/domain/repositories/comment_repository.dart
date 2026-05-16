import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';

/// 评论仓储接口
/// 使用 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class CommentRepository {
  /// 获取视频评论列表
  Task<Either<Failure, PageData<CommentEntity>>> getVideoComments({
    required int videoId,
    int page = 1,
    int pageSize = 20,
  });

  /// 获取评论回复列表
  Task<Either<Failure, PageData<CommentEntity>>> getCommentReplies({
    required int commentId,
    int page = 1,
    int pageSize = 20,
  });

  /// 获取评论详情
  Task<Either<Failure, CommentEntity>> getCommentDetail({
    required int commentId,
  });

  /// 创建评论
  Task<Either<Failure, CommentEntity>> createComment({
    required int videoId,
    required String content,
    int? parentId,
    int? rootId,
    int? replyToUserId,
  });

  /// 删除评论
  Task<Either<Failure, void>> deleteComment({required int commentId});
}
