import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import '../entities/video_upload_draft_entity.dart';
import '../repositories/video_repository.dart';

@lazySingleton
class GetVideoDraftUseCase
    implements UseCase<VideoUploadDraftEntity?, NoParams> {
  final VideoRepository repository;

  GetVideoDraftUseCase(this.repository);

  @override
  Task<Either<Failure, VideoUploadDraftEntity?>> call(NoParams params) {
    return repository.getVideoDraft();
  }
}
