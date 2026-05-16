import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/search/domain/entities/hot_search_entity.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';

@lazySingleton
class GetHotSearchesUseCase
    implements UseCase<List<HotSearchEntity>, NoParams> {
  final SearchRepository repository;

  GetHotSearchesUseCase(this.repository);

  @override
  Task<Either<Failure, List<HotSearchEntity>>> call(NoParams params) {
    return repository.getHotSearches();
  }
}
