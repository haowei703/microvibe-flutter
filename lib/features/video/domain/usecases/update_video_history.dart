import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@injectable
class UpdateVideoHistory implements UseCase<bool, UpdateVideoHistoryParams> {
  final VideoRepository repository;

  UpdateVideoHistory(this.repository);

  @override
  Task<Either<Failure, bool>> call(UpdateVideoHistoryParams params) {
    return repository.updateWatchHistory(
      videoId: params.videoId,
      position: params.position,
      duration: params.duration,
      finished: params.finished,
    );
  }
}

class UpdateVideoHistoryParams extends Equatable {
  final int videoId;
  final int position;
  final int duration;
  final bool? finished;

  const UpdateVideoHistoryParams({
    required this.videoId,
    required this.position,
    required this.duration,
    this.finished,
  });

  @override
  List<Object?> get props => [videoId, position, duration, finished];
}
