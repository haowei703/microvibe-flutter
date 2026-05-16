import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/interaction/domain/repositories/interaction_repository.dart';
import 'package:dartz/dartz.dart';

/// 点赞/取消点赞视频用例
@injectable
class LikeVideoUseCase implements UseCase<void, LikeVideoParams> {
  final InteractionRepository _repository;

  LikeVideoUseCase(this._repository);

  @override
  Task<Either<Failure, void>> call(LikeVideoParams params) {
    return params.isLike
        ? _repository.likeVideo(params.videoId)
        : _repository.unlikeVideo(params.videoId);
  }
}

class LikeVideoParams extends Equatable {
  final int videoId;
  final bool isLike;

  const LikeVideoParams({required this.videoId, required this.isLike});

  @override
  List<Object> get props => [videoId, isLike];
}
