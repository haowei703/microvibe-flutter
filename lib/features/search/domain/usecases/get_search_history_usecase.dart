import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/search/domain/entities/search_history_entity.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';

@lazySingleton
class GetSearchHistoryUseCase
    implements UseCase<List<SearchHistoryEntity>, NoParams> {
  final SearchRepository repository;

  GetSearchHistoryUseCase(this.repository);

  @override
  Task<Either<Failure, List<SearchHistoryEntity>>> call(NoParams params) {
    return repository.getSearchHistory();
  }
}
