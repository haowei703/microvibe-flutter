import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/social/data/datasources/social_remote_datasource.dart';
import 'package:microvibe/features/social/data/models/user_follow_model.dart';

part 'social_remote_datasource_impl.g.dart';

/// Retrofit API客户端（社交关系接口）
@RestApi()
abstract class SocialApiClient {
  factory SocialApiClient(Dio dio, {String baseUrl}) = _SocialApiClient;

  @POST('/api/v1/users/{id}/follow')
  Future<ApiResponse<void>> followUser(@Path('id') int userId);

  @DELETE('/api/v1/users/{id}/follow')
  Future<ApiResponse<void>> unfollowUser(@Path('id') int userId);

  @GET('/api/v1/users/{id}/followers')
  Future<ApiResponse<PageData<UserFollowModel>>> getFollowers(
    @Path('id') int userId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/users/{id}/following')
  Future<ApiResponse<PageData<UserFollowModel>>> getFollowing(
    @Path('id') int userId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @POST('/api/v1/users/blacklist')
  Future<ApiResponse<void>> blockUser(@Body() Map<String, dynamic> body);
}

/// 社交关系远程数据源实现
@LazySingleton(as: SocialRemoteDataSource)
class SocialRemoteDataSourceImpl implements SocialRemoteDataSource {
  final SocialApiClient apiClient;

  SocialRemoteDataSourceImpl(Dio dio) : apiClient = SocialApiClient(dio);

  @override
  Task<Either<Failure, void>> followUser(int userId) {
    return apiCall(
      () => apiClient.followUser(userId),
      tag: 'SocialAPI.followUser',
    );
  }

  @override
  Task<Either<Failure, void>> unfollowUser(int userId) {
    return apiCall(
      () => apiClient.unfollowUser(userId),
      tag: 'SocialAPI.unfollowUser',
    );
  }

  @override
  Task<Either<Failure, PageData<UserFollowModel>>> getFollowers({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getFollowers(userId, page, pageSize),
      tag: 'SocialAPI.getFollowers',
    );
  }

  @override
  Task<Either<Failure, PageData<UserFollowModel>>> getFollowing({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getFollowing(userId, page, pageSize),
      tag: 'SocialAPI.getFollowing',
    );
  }

  @override
  Task<Either<Failure, void>> blockUser(int userId) {
    return apiCall(
      () => apiClient.blockUser({'blocked_user_id': userId}),
      tag: 'SocialAPI.blockUser',
    );
  }
}
