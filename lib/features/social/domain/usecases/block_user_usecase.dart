import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/social/domain/repositories/social_repository.dart';

/// 拉黑用户用例
@injectable
class BlockUserUseCase implements UseCase<void, BlockUserParams> {
  final SocialRepository repository;

  BlockUserUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(BlockUserParams params) {
    return repository.blockUser(params.userId);
  }
}

class BlockUserParams extends Equatable {
  final int userId;

  const BlockUserParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
