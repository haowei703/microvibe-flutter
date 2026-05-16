import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/network_info.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/video/data/datasources/video_remote_datasource.dart';
import 'package:microvibe/features/video/data/datasources/video_local_datasource.dart';
import 'package:microvibe/features/video/data/models/video_upload_draft_model.dart';
import 'package:microvibe/features/video/domain/entities/video_upload_draft_entity.dart';
import 'package:microvibe/features/video/domain/entities/category_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_history_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 视频仓库实现 - Data Layer
@LazySingleton(as: VideoRepository)
class VideoRepositoryImpl implements VideoRepository {
  final VideoRemoteDataSource remoteDataSource;
  final VideoLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  VideoRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Task<Either<Failure, List<CategoryEntity>>> getCategories() {
    return remoteDataSource.getCategories().map(
      (either) => either.map((list) => list.map((m) => m.toEntity()).toList()),
    );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getVideoFeed({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getFeed(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getHotVideos({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getHotVideos(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getFollowVideos({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getFollowVideos(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getFriendsVideos({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getFriendsVideos(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, VideoEntity>> getVideoDetail({required int id}) {
    return remoteDataSource
        .getVideoDetail(id: id)
        .map((either) => either.map((model) => model.toEntity()));
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getUserVideos({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getUserVideos(userId: userId, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getMyVideos({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getMyVideos(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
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
  }) {
    return Task(() async {
      MultipartFile mapVideo;
      if (fileBytes != null) {
        mapVideo = MultipartFile.fromBytes(
          fileBytes,
          filename: fileName ?? 'video.mp4',
        );
      } else if (filePath != null) {
        mapVideo = await MultipartFile.fromFile(
          filePath,
          filename: fileName ?? filePath.split('/').last,
        );
      } else {
        throw Exception(
          "必须提供视频文件路径或二进制数据 (Must provide either filePath or fileBytes)",
        );
      }

      MultipartFile? mapCover;
      if (coverBytes != null) {
        mapCover = MultipartFile.fromBytes(
          coverBytes,
          filename: coverName ?? 'cover.jpg',
        );
      } else if (coverPath != null) {
        mapCover = await MultipartFile.fromFile(
          coverPath,
          filename: coverName ?? coverPath.split('/').last,
        );
      }

      return (mapVideo, mapCover);
    }).flatMap((files) {
      return remoteDataSource
          .uploadVideo(
            video: files.$1,
            cover: files.$2,
            title: title,
            description: description,
            categoryId: categoryId,
            tags: tags,
            isPublic: isPublic,
            allowComment: allowComment,
          )
          .map((either) => either.map((model) => model.toEntity()));
    });
  }

  @override
  Task<Either<Failure, void>> auditVideo({
    required int id,
    required int status,
  }) {
    return remoteDataSource.auditVideo(id: id, status: status);
  }

  @override
  Task<Either<Failure, VideoEntity>> updateVideo({
    required int id,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
  }) {
    return remoteDataSource
        .updateVideo(
          id: id,
          title: title,
          description: description,
          categoryId: categoryId,
          tags: tags,
          isPublic: isPublic,
          allowComment: allowComment,
        )
        .map((either) => either.map((model) => model.toEntity()));
  }

  @override
  Task<Either<Failure, void>> deleteVideo({required int id}) {
    return remoteDataSource.deleteVideo(id: id);
  }

  @override
  Task<Either<Failure, bool>> updateWatchHistory({
    required int videoId,
    required int position,
    required int duration,
    bool? finished,
  }) {
    return remoteDataSource.updateHistory(
      videoId: videoId,
      position: position,
      duration: duration,
      finished: finished,
    );
  }

  @override
  Task<Either<Failure, PageData<VideoHistoryEntity>>> getWatchHistory({
    required int page,
    required int pageSize,
    bool? finished,
  }) {
    return remoteDataSource
        .getWatchHistory(page: page, pageSize: pageSize, finished: finished)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, void>> deleteHistory({required int id}) {
    return remoteDataSource.deleteHistory(id: id);
  }

  @override
  Task<Either<Failure, void>> clearHistory() {
    return remoteDataSource.clearHistory();
  }

  @override
  Task<Either<Failure, void>> recordPlay({required int id}) {
    return remoteDataSource.recordPlay(id: id);
  }

  @override
  Task<Either<Failure, void>> saveVideoDraft(VideoUploadDraftEntity draft) {
    return Task(() async {
      try {
        await localDataSource.saveDraft(
          VideoUploadDraftModel.fromEntity(draft),
        );
        return const Right(null);
      } catch (e) {
        return Left(CacheFailure(e.toString()));
      }
    });
  }

  @override
  Task<Either<Failure, VideoUploadDraftEntity?>> getVideoDraft() {
    return Task(() async {
      try {
        final draftModel = await localDataSource.getDraft();
        return Right(draftModel?.toEntity());
      } catch (e) {
        return Left(CacheFailure(e.toString()));
      }
    });
  }

  @override
  Task<Either<Failure, void>> clearVideoDraft() {
    return Task(() async {
      try {
        await localDataSource.clearDraft();
        return const Right(null);
      } catch (e) {
        return Left(CacheFailure(e.toString()));
      }
    });
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getRecommendedVideos({
    required int page,
    required int pageSize,
  }) => getVideoFeed(page: page, pageSize: pageSize);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getFollowingVideos({
    required int page,
    required int pageSize,
  }) => getFollowVideos(page: page, pageSize: pageSize);
}
