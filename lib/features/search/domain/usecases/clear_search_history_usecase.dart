import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';

@lazySingleton
class ClearSearchHistoryUseCase implements UseCase<void, NoParams> {
  final SearchRepository repository;

  ClearSearchHistoryUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(NoParams params) {
    return repository.clearSearchHistory();
  }
}
