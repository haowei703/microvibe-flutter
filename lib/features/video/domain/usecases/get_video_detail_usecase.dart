import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@injectable
class GetVideoDetailUseCase {
  final VideoRepository repository;

  GetVideoDetailUseCase(this.repository);

  Task<Either<Failure, VideoEntity>> call(int videoId) {
    return repository.getVideoDetail(id: videoId);
  }
}
