import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 删除直播间用例
class DeleteLiveUseCase implements UseCase<void, DeleteLiveParams> {
  final LiveRepository repository;

  DeleteLiveUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(DeleteLiveParams params) {
    return repository.deleteLive(params.id);
  }
}

class DeleteLiveParams extends Equatable {
  final int id;

  const DeleteLiveParams({required this.id});

  @override
  List<Object?> get props => [id];
}
