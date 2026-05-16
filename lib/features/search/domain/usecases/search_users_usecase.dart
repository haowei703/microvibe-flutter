import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';
import 'search_params.dart';

@lazySingleton
class SearchUsersUseCase
    implements UseCase<PageData<UserEntity>, SearchPageParams> {
  final SearchRepository repository;

  SearchUsersUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<UserEntity>>> call(SearchPageParams params) {
    return repository.searchUsers(
      keyword: params.keyword,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
