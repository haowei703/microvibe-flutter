import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/video/data/models/category_model.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/video/data/models/video_history_model.dart';

/// 视频远程数据源接口 - Data Layer
/// 使用 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class VideoRemoteDataSource {
  /// 获取视频分类列表
  Task<Either<Failure, List<CategoryModel>>> getCategories();

  /// 获取推荐视频流
  Task<Either<Failure, PageData<VideoModel>>> getFeed({
    required int page,
    required int pageSize,
  });

  /// 获取热门视频
  Task<Either<Failure, PageData<VideoModel>>> getHotVideos({
    required int page,
    required int pageSize,
  });

  /// 获取关注用户的视频（需认证）
  Task<Either<Failure, PageData<VideoModel>>> getFollowVideos({
    required int page,
    required int pageSize,
  });

  /// 获取朋友（双向关注）的视频流（需认证）
  Task<Either<Failure, PageData<VideoModel>>> getFriendsVideos({
    required int page,
    required int pageSize,
  });

  /// 获取视频详情
  Task<Either<Failure, VideoModel>> getVideoDetail({required int id});

  /// 获取用户的视频列表
  Task<Either<Failure, PageData<VideoModel>>> getUserVideos({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 获取当前登录用户的视频列表
  Task<Either<Failure, PageData<VideoModel>>> getMyVideos({
    required int page,
    required int pageSize,
  });

  /// 上传视频（需认证）
  Task<Either<Failure, VideoModel>> uploadVideo({
    required MultipartFile video,
    MultipartFile? cover,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
    ProgressCallback? onSendProgress,
  });

  /// 审核视频状态 (管理员)
  Task<Either<Failure, void>> auditVideo({
    required int id,
    required int status,
  });

  /// 更新视频信息（需认证）
  Task<Either<Failure, VideoModel>> updateVideo({
    required int id,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
  });

  /// 删除视频（需认证）
  Task<Either<Failure, void>> deleteVideo({required int id});

  /// 更新播放历史（需认证）
  Task<Either<Failure, bool>> updateHistory({
    required int videoId,
    required int position,
    required int duration,
    bool? finished,
  });

  /// 获取播放历史（需认证）
  Task<Either<Failure, PageData<VideoHistoryModel>>> getWatchHistory({
    required int page,
    required int pageSize,
    bool? finished,
  });

  /// 删除单条历史记录（需认证）
  Task<Either<Failure, void>> deleteHistory({required int id});

  /// 清空播放历史（需认证）
  Task<Either<Failure, void>> clearHistory();

  /// 记录视频播放（无需认证）
  Task<Either<Failure, void>> recordPlay({required int id});
}
