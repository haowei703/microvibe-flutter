import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/social/data/datasources/social_remote_datasource.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';
import 'package:microvibe/features/social/domain/repositories/social_repository.dart';

/// 社交关系仓库实现
@LazySingleton(as: SocialRepository)
class SocialRepositoryImpl implements SocialRepository {
  final SocialRemoteDataSource remoteDataSource;

  SocialRepositoryImpl(this.remoteDataSource);

  @override
  Task<Either<Failure, void>> followUser(int userId) {
    return remoteDataSource.followUser(userId);
  }

  @override
  Task<Either<Failure, void>> unfollowUser(int userId) {
    return remoteDataSource.unfollowUser(userId);
  }

  @override
  Task<Either<Failure, PageData<UserFollowEntity>>> getFollowers({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getFollowers(userId: userId, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (pageData) => PageData(
              list: pageData.list.map((model) => model.toEntity()).toList(),
              total: pageData.total,
              page: pageData.page,
              pageSize: pageData.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<UserFollowEntity>>> getFollowing({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getFollowing(userId: userId, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (pageData) => PageData(
              list: pageData.list.map((model) => model.toEntity()).toList(),
              total: pageData.total,
              page: pageData.page,
              pageSize: pageData.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, void>> blockUser(int userId) {
    return remoteDataSource.blockUser(userId);
  }
}
