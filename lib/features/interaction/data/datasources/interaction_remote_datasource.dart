import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

/// 交互远程数据源接口
abstract class InteractionRemoteDataSource {
  /// 点赞视频
  Task<Either<Failure, void>> likeVideo(int videoId);

  /// 取消点赞视频
  Task<Either<Failure, void>> unlikeVideo(int videoId);

  /// 收藏视频
  Task<Either<Failure, void>> favoriteVideo(int videoId);

  /// 取消收藏视频
  Task<Either<Failure, void>> unfavoriteVideo(int videoId);

  /// 获取用户点赞的视频列表
  Task<Either<Failure, PageData<VideoEntity>>> getLikedVideos({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 获取用户收藏的视频列表
  Task<Either<Failure, PageData<VideoEntity>>> getFavoriteVideos({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 点赞评论
  Task<Either<Failure, void>> likeComment(int commentId);

  /// 取消点赞评论
  Task<Either<Failure, void>> unlikeComment(int commentId);
}
