import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/social/data/models/user_follow_model.dart';

/// 社交关系远程数据源接口
abstract class SocialRemoteDataSource {
  /// 关注用户
  Task<Either<Failure, void>> followUser(int userId);

  /// 取消关注用户
  Task<Either<Failure, void>> unfollowUser(int userId);

  /// 获取用户的粉丝列表
  Task<Either<Failure, PageData<UserFollowModel>>> getFollowers({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 获取用户的关注列表
  Task<Either<Failure, PageData<UserFollowModel>>> getFollowing({
    required int userId,
    required int page,
    required int pageSize,
  });

  /// 拉黑用户
  Task<Either<Failure, void>> blockUser(int userId);
}
