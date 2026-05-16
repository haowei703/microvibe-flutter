import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/interaction/data/datasources/interaction_remote_datasource.dart';
import 'package:microvibe/features/interaction/domain/repositories/interaction_repository.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

/// 交互仓库实现
@LazySingleton(as: InteractionRepository)
class InteractionRepositoryImpl implements InteractionRepository {
  final InteractionRemoteDataSource remoteDataSource;

  InteractionRepositoryImpl(this.remoteDataSource);

  @override
  Task<Either<Failure, void>> likeVideo(int videoId) {
    return remoteDataSource.likeVideo(videoId);
  }

  @override
  Task<Either<Failure, void>> unlikeVideo(int videoId) {
    return remoteDataSource.unlikeVideo(videoId);
  }

  @override
  Task<Either<Failure, void>> favoriteVideo(int videoId) {
    return remoteDataSource.favoriteVideo(videoId);
  }

  @override
  Task<Either<Failure, void>> unfavoriteVideo(int videoId) {
    return remoteDataSource.unfavoriteVideo(videoId);
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getLikedVideos({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource.getLikedVideos(
      userId: userId,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getFavoriteVideos({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource.getFavoriteVideos(
      userId: userId,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Task<Either<Failure, void>> likeComment(int commentId) {
    return remoteDataSource.likeComment(commentId);
  }

  @override
  Task<Either<Failure, void>> unlikeComment(int commentId) {
    return remoteDataSource.unlikeComment(commentId);
  }
}
