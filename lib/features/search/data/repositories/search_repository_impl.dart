import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/data/datasources/search_remote_datasource.dart';
import 'package:microvibe/features/search/data/models/search_suggestions_model.dart';
import 'package:microvibe/features/search/domain/entities/hashtag_entity.dart';
import 'package:microvibe/features/search/domain/entities/hot_search_entity.dart';
import 'package:microvibe/features/search/domain/entities/search_history_entity.dart';
import 'package:microvibe/features/search/domain/entities/search_response_entity.dart';
import 'package:microvibe/features/search/domain/repositories/search_repository.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

@LazySingleton(as: SearchRepository)
class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource _remoteDataSource;

  SearchRepositoryImpl(this._remoteDataSource);

  @override
  Task<Either<Failure, SearchResponseEntity>> searchAll({
    required String keyword,
    required String type,
    required int page,
    required int pageSize,
  }) {
    return _remoteDataSource
        .searchAll(keyword: keyword, type: type, page: page, pageSize: pageSize)
        .map((either) => either.map((model) => model.toEntity()));
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> searchVideos({
    required String keyword,
    required int page,
    required int pageSize,
  }) {
    return _remoteDataSource
        .searchVideos(keyword: keyword, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (pageData) => PageData(
              list: pageData.list.map((m) => m.toEntity()).toList(),
              total: pageData.total,
              page: pageData.page,
              pageSize: pageData.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<UserEntity>>> searchUsers({
    required String keyword,
    required int page,
    required int pageSize,
  }) {
    return _remoteDataSource
        .searchUsers(keyword: keyword, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (pageData) => PageData(
              list: pageData.list.map((m) => m.toEntity()).toList(),
              total: pageData.total,
              page: pageData.page,
              pageSize: pageData.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<HashtagEntity>>> searchHashtags({
    required String keyword,
    required int page,
    required int pageSize,
  }) {
    return _remoteDataSource
        .searchHashtags(keyword: keyword, page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (pageData) => PageData(
              list: pageData.list.map((m) => m.toEntity()).toList(),
              total: pageData.total,
              page: pageData.page,
              pageSize: pageData.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, List<HotSearchEntity>>> getHotSearches() {
    return _remoteDataSource.getHotSearches().map(
      (either) =>
          either.map((models) => models.map((m) => m.toEntity()).toList()),
    );
  }

  @override
  Task<Either<Failure, List<String>>> getSearchSuggestions(String keyword) {
    return _remoteDataSource
        .getSearchSuggestions(keyword: keyword)
        .map((either) => either.map((model) => model.toStringList()));
  }

  @override
  Task<Either<Failure, List<SearchHistoryEntity>>> getSearchHistory() {
    return _remoteDataSource.getSearchHistory().map(
      (either) =>
          either.map((models) => models.map((m) => m.toEntity()).toList()),
    );
  }

  @override
  Task<Either<Failure, void>> clearSearchHistory() {
    return _remoteDataSource.clearSearchHistory();
  }
}
