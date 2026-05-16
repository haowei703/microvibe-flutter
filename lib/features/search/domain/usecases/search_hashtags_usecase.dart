import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/search/domain/entities/hashtag_entity.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';
import 'search_params.dart';

@lazySingleton
class SearchHashtagsUseCase
    implements UseCase<PageData<HashtagEntity>, SearchPageParams> {
  final SearchRepository repository;

  SearchHashtagsUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<HashtagEntity>>> call(SearchPageParams params) {
    return repository.searchHashtags(
      keyword: params.keyword,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
