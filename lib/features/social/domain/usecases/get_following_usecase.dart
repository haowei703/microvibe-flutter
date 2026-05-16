import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';
import 'package:microvibe/features/social/domain/repositories/social_repository.dart';
import 'package:microvibe/features/social/domain/usecases/get_followers_usecase.dart';

/// 获取用户关注列表用例
@injectable
class GetFollowingUseCase
    implements UseCase<PageData<UserFollowEntity>, GetFollowListParams> {
  final SocialRepository repository;

  GetFollowingUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<UserFollowEntity>>> call(
    GetFollowListParams params,
  ) {
    return repository.getFollowing(
      userId: params.userId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
