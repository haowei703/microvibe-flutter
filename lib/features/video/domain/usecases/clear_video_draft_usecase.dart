import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import '../repositories/video_repository.dart';

@lazySingleton
class ClearVideoDraftUseCase implements UseCase<void, NoParams> {
  final VideoRepository repository;

  ClearVideoDraftUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(NoParams params) {
    return repository.clearVideoDraft();
  }
}
