import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/social/domain/repositories/social_repository.dart';

/// 关注/取消关注用户用例
@injectable
class FollowUserUseCase implements UseCase<void, FollowUserParams> {
  final SocialRepository repository;

  FollowUserUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(FollowUserParams params) {
    return params.isFollow
        ? repository.followUser(params.userId)
        : repository.unfollowUser(params.userId);
  }
}

class FollowUserParams extends Equatable {
  final int userId;
  final bool isFollow;

  const FollowUserParams({required this.userId, required this.isFollow});

  @override
  List<Object> get props => [userId, isFollow];
}
