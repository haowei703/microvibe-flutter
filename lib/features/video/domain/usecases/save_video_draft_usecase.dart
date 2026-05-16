import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import '../entities/video_upload_draft_entity.dart';
import '../repositories/video_repository.dart';

@lazySingleton
class SaveVideoDraftUseCase implements UseCase<void, VideoUploadDraftEntity> {
  final VideoRepository repository;

  SaveVideoDraftUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(VideoUploadDraftEntity params) {
    return repository.saveVideoDraft(params);
  }
}
