import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/category_entity.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@lazySingleton
class GetCategoriesUseCase implements UseCase<List<CategoryEntity>, NoParams> {
  final VideoRepository repository;

  GetCategoriesUseCase(this.repository);

  @override
  Task<Either<Failure, List<CategoryEntity>>> call(NoParams params) {
    return repository.getCategories();
  }
}
