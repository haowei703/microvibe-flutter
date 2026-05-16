import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';

/// 社交关系仓库接口
abstract class SocialRepository {
  /// 关注用户
  Task<Either<Failure, void>> followUser(int userId);

  /// 取消关注用户
  Task<Either<Failure, void>> unfollowUser(int userId);

  /// 获取用户的粉丝列表
  Task<Either<Failure, PageData<UserFollowEntity>>> getFollowers({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 获取用户的关注列表
  Task<Either<Failure, PageData<UserFollowEntity>>> getFollowing({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 拉黑用户
  Task<Either<Failure, void>> blockUser(int userId);
}
