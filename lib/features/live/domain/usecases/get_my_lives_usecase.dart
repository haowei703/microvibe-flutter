import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 获取我的直播间用例
class GetMyLivesUseCase implements UseCase<List<LiveStreamEntity>, NoParams> {
  final LiveRepository repository;

  GetMyLivesUseCase(this.repository);

  @override
  Task<Either<Failure, List<LiveStreamEntity>>> call(NoParams params) {
    return repository.getMyLives();
  }
}
