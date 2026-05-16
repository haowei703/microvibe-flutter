import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/video/domain/entities/category_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_upload_draft_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_history_entity.dart';

/// 视频仓库接口 - Domain Layer
/// 定义了视频相关的领域服务，完全独立于具体的数据源实现技术。
/// 返回 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class VideoRepository {
  /// 获取视频分类列表
  Task<Either<Failure, List<CategoryEntity>>> getCategories();

  /// 获取推荐视频流
  Task<Either<Failure, PageData<VideoEntity>>> getVideoFeed({
    required int page,
    required int pageSize,
  });

  /// 获取推荐视频流（别名）
  Task<Either<Failure, PageData<VideoEntity>>> getRecommendedVideos({
    required int page,
    required int pageSize,
  });

  /// 获取热门视频
  Task<Either<Failure, PageData<VideoEntity>>> getHotVideos({
    required int page,
    required int pageSize,
  });

  /// 获取关注用户的视频
  Task<Either<Failure, PageData<VideoEntity>>> getFollowVideos({
    required int page,
    required int pageSize,
  });

  /// 获取关注用户的视频（别名）
  Task<Either<Failure, PageData<VideoEntity>>> getFollowingVideos({
    required int page,
    required int pageSize,
  });

  /// 获取朋友（双向关注）的视频流
  Task<Either<Failure, PageData<VideoEntity>>> getFriendsVideos({
    required int page,
    required int pageSize,
  });

  /// 获取视频详情
  Task<Either<Failure, VideoEntity>> getVideoDetail({required int id});

  /// 获取用户的视频列表
  Task<Either<Failure, PageData<VideoEntity>>> getUserVideos({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 获取当前登录用户的视频列表
  Task<Either<Failure, PageData<VideoEntity>>> getMyVideos({
    required int page,
    required int pageSize,
  });

  /// 上传视频（跨平台支持：提供 filePath 适用于移动端，提供 fileBytes 适用于 web）
  Task<Either<Failure, VideoEntity>> uploadVideo({
    String? title,
    String? description,
    String? filePath,
    Uint8List? fileBytes,
    String? fileName,
    String? coverPath,
    Uint8List? coverBytes,
    String? coverName,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
  });

  /// 审核视频状态 (管理员)
  Task<Either<Failure, void>> auditVideo({
    required int id,
    required int status,
  });

  /// 更新视频信息
  Task<Either<Failure, VideoEntity>> updateVideo({
    required int id,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
  });

  /// 删除视频
  Task<Either<Failure, void>> deleteVideo({required int id});

  /// 更新播放历史记录
  Task<Either<Failure, bool>> updateWatchHistory({
    required int videoId,
    required int position,
    required int duration,
    bool? finished,
  });

  /// 获取播放历史
  Task<Either<Failure, PageData<VideoHistoryEntity>>> getWatchHistory({
    required int page,
    required int pageSize,
    bool? finished,
  });

  /// 删除单条历史记录
  Task<Either<Failure, void>> deleteHistory({required int id});

  /// 清空播放历史
  Task<Either<Failure, void>> clearHistory();

  /// 记录视频播放
  Task<Either<Failure, void>> recordPlay({required int id});

  /// 保存视频草稿
  Task<Either<Failure, void>> saveVideoDraft(VideoUploadDraftEntity draft);

  /// 获取视频草稿
  Task<Either<Failure, VideoUploadDraftEntity?>> getVideoDraft();

  /// 清除视频草稿
  Task<Either<Failure, void>> clearVideoDraft();
}
