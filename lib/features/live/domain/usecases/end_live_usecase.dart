import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 结束直播用例
class EndLiveUseCase implements UseCase<LiveStreamEntity, EndLiveParams> {
  final LiveRepository repository;

  EndLiveUseCase(this.repository);

  @override
  Task<Either<Failure, LiveStreamEntity>> call(EndLiveParams params) {
    return repository.endLive(params.id);
  }
}

class EndLiveParams extends Equatable {
  final int id;

  const EndLiveParams({required this.id});

  @override
  List<Object?> get props => [id];
}
