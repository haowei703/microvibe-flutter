import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/comment/data/models/comment_model.dart';
import 'package:microvibe/features/comment/data/models/create_comment_request.dart';

/// 评论远程数据源接口
/// 使用 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class CommentRemoteDataSource {
  /// 获取视频评论列表
  Task<Either<Failure, PageData<CommentModel>>> getVideoComments({
    required int videoId,
    required int page,
    required int pageSize,
  });

  /// 获取评论回复列表
  Task<Either<Failure, PageData<CommentModel>>> getCommentReplies({
    required int commentId,
    required int page,
    required int pageSize,
  });

  /// 获取评论详情
  Task<Either<Failure, CommentModel>> getCommentDetail({
    required int commentId,
  });

  /// 创建评论
  Task<Either<Failure, CommentModel>> createComment({
    required CreateCommentRequest request,
  });

  /// 删除评论
  Task<Either<Failure, void>> deleteComment({required int commentId});

  /// 获取当前用户收到的评论聚合
  Task<Either<Failure, PageData<CommentModel>>> getReceivedComments({
    required int page,
    required int pageSize,
  });
}
