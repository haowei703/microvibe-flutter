import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 开始直播用例
class StartLiveUseCase implements UseCase<LiveStreamEntity, StartLiveParams> {
  final LiveRepository repository;

  StartLiveUseCase(this.repository);

  @override
  Task<Either<Failure, LiveStreamEntity>> call(StartLiveParams params) {
    return repository.startLive(params.id);
  }
}

class StartLiveParams extends Equatable {
  final int id;

  const StartLiveParams({required this.id});

  @override
  List<Object?> get props => [id];
}
