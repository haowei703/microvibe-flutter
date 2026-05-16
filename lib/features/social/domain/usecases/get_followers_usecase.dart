import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';
import 'package:microvibe/features/social/domain/repositories/social_repository.dart';

/// 获取用户粉丝列表用例
@injectable
class GetFollowersUseCase
    implements UseCase<PageData<UserFollowEntity>, GetFollowListParams> {
  final SocialRepository repository;

  GetFollowersUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<UserFollowEntity>>> call(
    GetFollowListParams params,
  ) {
    return repository.getFollowers(
      userId: params.userId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetFollowListParams extends Equatable {
  final int userId;
  final int page;
  final int pageSize;

  const GetFollowListParams({
    required this.userId,
    required this.page,
    required this.pageSize,
  });

  @override
  List<Object> get props => [userId, page, pageSize];
}
