import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 点赞直播用例
class LikeLiveUseCase implements UseCase<void, LikeLiveParams> {
  final LiveRepository repository;

  LikeLiveUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(LikeLiveParams params) {
    return repository.likeLive(params.id);
  }
}

class LikeLiveParams extends Equatable {
  final int id;

  const LikeLiveParams({required this.id});

  @override
  List<Object?> get props => [id];
}
