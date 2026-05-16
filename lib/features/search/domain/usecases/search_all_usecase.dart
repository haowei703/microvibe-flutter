import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/search/domain/entities/search_response_entity.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';

class SearchAllParams {
  final String keyword;
  final String type;
  final int page;
  final int pageSize;

  SearchAllParams({
    required this.keyword,
    this.type = 'all',
    this.page = 1,
    this.pageSize = 10,
  });
}

@lazySingleton
class SearchAllUseCase
    implements UseCase<SearchResponseEntity, SearchAllParams> {
  final SearchRepository repository;

  SearchAllUseCase(this.repository);

  @override
  Task<Either<Failure, SearchResponseEntity>> call(SearchAllParams params) {
    return repository.searchAll(
      keyword: params.keyword,
      type: params.type,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
