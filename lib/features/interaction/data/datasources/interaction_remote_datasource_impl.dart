import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/interaction/data/datasources/interaction_remote_datasource.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

part 'interaction_remote_datasource_impl.g.dart';

/// Retrofit API 客户端（交互相关接口）
@RestApi()
abstract class InteractionApiClient {
  factory InteractionApiClient(Dio dio, {String baseUrl}) =
      _InteractionApiClient;

  // 视频点赞
  @POST('/api/v1/videos/{id}/like')
  Future<ApiResponse<void>> likeVideo(@Path('id') int id);

  @DELETE('/api/v1/videos/{id}/like')
  Future<ApiResponse<void>> unlikeVideo(@Path('id') int id);

  // 视频收藏
  @POST('/api/v1/videos/{id}/favorite')
  Future<ApiResponse<void>> favoriteVideo(@Path('id') int id);

  @DELETE('/api/v1/videos/{id}/favorite')
  Future<ApiResponse<void>> unfavoriteVideo(@Path('id') int id);

  // 获取点赞/收藏列表
  @GET('/api/v1/users/{id}/likes')
  Future<ApiResponse<PageData<VideoModel>>> getLikedVideos(
    @Path('id') int userId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/users/{id}/favorites')
  Future<ApiResponse<PageData<VideoModel>>> getFavoriteVideos(
    @Path('id') int userId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  // 评论点赞
  @POST('/api/v1/comments/{id}/like')
  Future<ApiResponse<void>> likeComment(@Path('id') int id);

  @DELETE('/api/v1/comments/{id}/like')
  Future<ApiResponse<void>> unlikeComment(@Path('id') int id);
}

/// 交互远程数据源实现
@LazySingleton(as: InteractionRemoteDataSource)
class InteractionRemoteDataSourceImpl implements InteractionRemoteDataSource {
  final InteractionApiClient apiClient;

  InteractionRemoteDataSourceImpl(Dio dio)
    : apiClient = InteractionApiClient(dio);

  @override
  Task<Either<Failure, void>> likeVideo(int videoId) {
    return apiCall(
      () => apiClient.likeVideo(videoId),
      tag: 'InteractionAPI.likeVideo',
    );
  }

  @override
  Task<Either<Failure, void>> unlikeVideo(int videoId) {
    return apiCall(
      () => apiClient.unlikeVideo(videoId),
      tag: 'InteractionAPI.unlikeVideo',
    );
  }

  @override
  Task<Either<Failure, void>> favoriteVideo(int videoId) {
    return apiCall(
      () => apiClient.favoriteVideo(videoId),
      tag: 'InteractionAPI.favoriteVideo',
    );
  }

  @override
  Task<Either<Failure, void>> unfavoriteVideo(int videoId) {
    return apiCall(
      () => apiClient.unfavoriteVideo(videoId),
      tag: 'InteractionAPI.unfavoriteVideo',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoEntity>>> getLikedVideos({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getLikedVideos(userId, page, pageSize),
      tag: 'InteractionAPI.getLikedVideos',
    ).map(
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
  Task<Either<Failure, PageData<VideoEntity>>> getFavoriteVideos({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getFavoriteVideos(userId, page, pageSize),
      tag: 'InteractionAPI.getFavoriteVideos',
    ).map(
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
  Task<Either<Failure, void>> likeComment(int commentId) {
    return apiCall(
      () => apiClient.likeComment(commentId),
      tag: 'InteractionAPI.likeComment',
    );
  }

  @override
  Task<Either<Failure, void>> unlikeComment(int commentId) {
    return apiCall(
      () => apiClient.unlikeComment(commentId),
      tag: 'InteractionAPI.unlikeComment',
    );
  }
}
