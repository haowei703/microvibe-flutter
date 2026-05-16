import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 加入直播间用例
class JoinLiveUseCase implements UseCase<void, JoinLiveParams> {
  final LiveRepository repository;

  JoinLiveUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(JoinLiveParams params) {
    return repository.joinLive(params.roomId);
  }
}

class JoinLiveParams extends Equatable {
  final String roomId;

  const JoinLiveParams({required this.roomId});

  @override
  List<Object?> get props => [roomId];
}
