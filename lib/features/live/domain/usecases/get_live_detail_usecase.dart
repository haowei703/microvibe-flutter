import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 获取直播间详情用例
class GetLiveDetailUseCase
    implements UseCase<LiveStreamEntity, GetLiveDetailParams> {
  final LiveRepository repository;

  GetLiveDetailUseCase(this.repository);

  @override
  Task<Either<Failure, LiveStreamEntity>> call(GetLiveDetailParams params) {
    return repository.getLiveDetail(params.id);
  }
}

class GetLiveDetailParams extends Equatable {
  final int id;

  const GetLiveDetailParams({required this.id});

  @override
  List<Object?> get props => [id];
}
