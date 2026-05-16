import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 根据房间ID获取直播间用例
class GetLiveByRoomIdUseCase
    implements UseCase<LiveStreamEntity, GetLiveByRoomIdParams> {
  final LiveRepository repository;

  GetLiveByRoomIdUseCase(this.repository);

  @override
  Task<Either<Failure, LiveStreamEntity>> call(GetLiveByRoomIdParams params) {
    return repository.getLiveByRoomId(params.roomId);
  }
}

class GetLiveByRoomIdParams extends Equatable {
  final String roomId;

  const GetLiveByRoomIdParams({required this.roomId});

  @override
  List<Object?> get props => [roomId];
}
