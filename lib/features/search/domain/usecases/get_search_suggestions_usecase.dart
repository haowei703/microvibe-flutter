import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';

@lazySingleton
class GetSearchSuggestionsUseCase implements UseCase<List<String>, String> {
  final SearchRepository repository;

  GetSearchSuggestionsUseCase(this.repository);

  @override
  Task<Either<Failure, List<String>>> call(String keyword) {
    return repository.getSearchSuggestions(keyword);
  }
}
