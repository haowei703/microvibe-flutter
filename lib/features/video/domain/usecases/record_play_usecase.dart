import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 记录视频播放用例（无需登录，按人次统计播放量）
@injectable
class RecordPlayUseCase implements UseCase<void, RecordPlayParams> {
  final VideoRepository repository;

  RecordPlayUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(RecordPlayParams params) {
    return repository.recordPlay(id: params.videoId);
  }
}

class RecordPlayParams extends Equatable {
  final int videoId;

  const RecordPlayParams({required this.videoId});

  @override
  List<Object> get props => [videoId];
}
