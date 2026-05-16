import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@injectable
class ClearVideoHistory implements UseCase<void, NoParams> {
  final VideoRepository repository;

  ClearVideoHistory(this.repository);

  @override
  Task<Either<Failure, void>> call(NoParams params) {
    return repository.clearHistory();
  }
}
