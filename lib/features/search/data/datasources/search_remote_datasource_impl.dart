import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:microvibe/features/search/data/datasources/search_remote_datasource.dart';
import 'package:microvibe/features/search/data/models/hashtag_model.dart';
import 'package:microvibe/features/search/data/models/hot_search_model.dart';
import 'package:microvibe/features/search/data/models/search_history_model.dart';
import 'package:microvibe/features/search/data/models/search_response_model.dart';
import 'package:microvibe/features/search/data/models/search_suggestions_model.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';

part 'search_remote_datasource_impl.g.dart';

/// Retrofit API 客户端（搜索相关接口）
@RestApi()
abstract class SearchApiClient {
  factory SearchApiClient(Dio dio, {String baseUrl}) = _SearchApiClient;

  @GET('/api/v1/search')
  Future<ApiResponse<SearchResponseModel>> searchAll({
    @Query('keyword') required String keyword,
    @Query('type') required String type,
    @Query('page') required int page,
    @Query('page_size') required int pageSize,
  });

  @GET('/api/v1/search/videos')
  Future<ApiResponse<PageData<VideoModel>>> searchVideos({
    @Query('keyword') required String keyword,
    @Query('page') required int page,
    @Query('page_size') required int pageSize,
  });

  @GET('/api/v1/search/users')
  Future<ApiResponse<PageData<UserModel>>> searchUsers({
    @Query('keyword') required String keyword,
    @Query('page') required int page,
    @Query('page_size') required int pageSize,
  });

  @GET('/api/v1/search/hashtags')
  Future<ApiResponse<PageData<HashtagModel>>> searchHashtags({
    @Query('keyword') required String keyword,
    @Query('page') required int page,
    @Query('page_size') required int pageSize,
  });

  @GET('/api/v1/search/hot')
  Future<ApiResponse<List<HotSearchModel>>> getHotSearches();

  @GET('/api/v1/search/suggestions')
  Future<ApiResponse<SearchSuggestionsModel>> getSearchSuggestions({
    @Query('keyword') required String keyword,
  });

  @GET('/api/v1/search/history')
  Future<ApiResponse<List<SearchHistoryModel>>> getSearchHistory();

  @DELETE('/api/v1/search/history')
  Future<ApiResponse<void>> clearSearchHistory();
}

/// 搜索远程数据源实现
@LazySingleton(as: SearchRemoteDataSource)
class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final SearchApiClient apiClient;

  SearchRemoteDataSourceImpl(Dio dio) : apiClient = SearchApiClient(dio);

  @override
  Task<Either<Failure, SearchResponseModel>> searchAll({
    required String keyword,
    required String type,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.searchAll(
        keyword: keyword,
        type: type,
        page: page,
        pageSize: pageSize,
      ),
      tag: 'SearchAPI.searchAll',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> searchVideos({
    required String keyword,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.searchVideos(
        keyword: keyword,
        page: page,
        pageSize: pageSize,
      ),
      tag: 'SearchAPI.searchVideos',
    );
  }

  @override
  Task<Either<Failure, PageData<UserModel>>> searchUsers({
    required String keyword,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.searchUsers(
        keyword: keyword,
        page: page,
        pageSize: pageSize,
      ),
      tag: 'SearchAPI.searchUsers',
    );
  }

  @override
  Task<Either<Failure, PageData<HashtagModel>>> searchHashtags({
    required String keyword,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.searchHashtags(
        keyword: keyword,
        page: page,
        pageSize: pageSize,
      ),
      tag: 'SearchAPI.searchHashtags',
    );
  }

  @override
  Task<Either<Failure, List<HotSearchModel>>> getHotSearches() {
    return apiCall(
      () => apiClient.getHotSearches(),
      tag: 'SearchAPI.getHotSearches',
    );
  }

  @override
  Task<Either<Failure, SearchSuggestionsModel>> getSearchSuggestions({
    required String keyword,
  }) {
    return apiCall(
      () => apiClient.getSearchSuggestions(keyword: keyword),
      tag: 'SearchAPI.getSearchSuggestions',
    );
  }

  @override
  Task<Either<Failure, List<SearchHistoryModel>>> getSearchHistory() {
    return apiCall(
      () => apiClient.getSearchHistory(),
      tag: 'SearchAPI.getSearchHistory',
    );
  }

  @override
  Task<Either<Failure, void>> clearSearchHistory() {
    return apiCall(
      () => apiClient.clearSearchHistory(),
      tag: 'SearchAPI.clearSearchHistory',
    );
  }
}
