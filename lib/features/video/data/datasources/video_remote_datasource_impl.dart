import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/video/data/datasources/video_remote_datasource.dart';
import 'package:microvibe/features/video/data/models/category_model.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/video/data/models/video_history_model.dart';
import 'package:microvibe/features/video/data/models/history_update_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:microvibe/core/utils/api_helper.dart';

part 'video_remote_datasource_impl.g.dart';

/// Retrofit API 客户端（视频相关接口）
@RestApi()
abstract class VideoApiClient {
  factory VideoApiClient(Dio dio, {String baseUrl}) = _VideoApiClient;

  @GET('/api/v1/categories')
  Future<ApiResponse<List<CategoryModel>>> getCategories();

  @GET('/api/v1/videos/feed')
  Future<ApiResponse<PageData<VideoModel>>> getFeed(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/videos/hot')
  Future<ApiResponse<PageData<VideoModel>>> getHotVideos(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/videos/follow')
  Future<ApiResponse<PageData<VideoModel>>> getFollowVideos(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/videos/friends')
  Future<ApiResponse<PageData<VideoModel>>> getFriendsVideos(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/videos/{id}')
  Future<ApiResponse<VideoModel>> getVideoDetail(@Path('id') int id);

  @GET('/api/v1/users/{id}/videos')
  Future<ApiResponse<PageData<VideoModel>>> getUserVideos(
    @Path('id') int userId,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/users/me/videos')
  Future<ApiResponse<PageData<VideoModel>>> getMyVideos(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @POST('/api/v1/videos/upload')
  @MultiPart()
  Future<ApiResponse<VideoModel>> uploadVideo({
    @Part(name: 'video') required MultipartFile video,
    @Part(name: 'cover') MultipartFile? cover,
    @Part(name: 'title') String? title,
    @Part(name: 'description') String? description,
    @Part(name: 'category_id') int? categoryId,
    @Part(name: 'tags') String? tags,
    @Part(name: 'is_public') bool? isPublic,
    @Part(name: 'allow_comment') bool? allowComment,
    @SendProgress() ProgressCallback? onSendProgress,
  });

  @POST('/api/v1/videos/{id}/audit')
  Future<ApiResponse<void>> auditVideo(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT('/api/v1/videos/{id}')
  Future<ApiResponse<VideoModel>> updateVideo(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE('/api/v1/videos/{id}')
  Future<ApiResponse<void>> deleteVideo(@Path('id') int id);

  @POST('/api/v1/videos/{id}/play')
  Future<ApiResponse<void>> recordPlay(@Path('id') int id);

  @POST('/api/v1/videos/{id}/history')
  Future<ApiResponse<HistoryUpdateResponse>> updateHistory(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @GET('/api/v1/users/me/history')
  Future<ApiResponse<PageData<VideoHistoryModel>>> getWatchHistory(
    @Query('page') int page,
    @Query('page_size') int pageSize,
    @Query('finished') bool? finished,
  );

  @DELETE('/api/v1/users/me/history/{history_id}')
  Future<ApiResponse<void>> deleteHistory(@Path('history_id') int id);

  @DELETE('/api/v1/users/me/history')
  Future<ApiResponse<void>> clearHistory();
}

/// 视频远程数据源实现
@LazySingleton(as: VideoRemoteDataSource)
class VideoRemoteDataSourceImpl implements VideoRemoteDataSource {
  final VideoApiClient apiClient;

  VideoRemoteDataSourceImpl(Dio dio) : apiClient = VideoApiClient(dio);

  @override
  Task<Either<Failure, List<CategoryModel>>> getCategories() {
    return apiCall(
      () => apiClient.getCategories(),
      tag: 'VideoAPI.getCategories',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> getFeed({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getFeed(page, pageSize),
      tag: 'VideoAPI.getFeed',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> getHotVideos({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getHotVideos(page, pageSize),
      tag: 'VideoAPI.getHotVideos',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> getFollowVideos({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getFollowVideos(page, pageSize),
      tag: 'VideoAPI.getFollowVideos',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> getFriendsVideos({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getFriendsVideos(page, pageSize),
      tag: 'VideoAPI.getFriendsVideos',
    );
  }

  @override
  Task<Either<Failure, VideoModel>> getVideoDetail({required int id}) {
    return apiCall(
      () => apiClient.getVideoDetail(id),
      tag: 'VideoAPI.getVideoDetail',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> getUserVideos({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getUserVideos(userId, page, pageSize),
      tag: 'VideoAPI.getUserVideos',
    );
  }

  @override
  Task<Either<Failure, PageData<VideoModel>>> getMyVideos({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getMyVideos(page, pageSize),
      tag: 'VideoAPI.getMyVideos',
    );
  }

  @override
  Task<Either<Failure, VideoModel>> uploadVideo({
    required MultipartFile video,
    MultipartFile? cover,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
    ProgressCallback? onSendProgress,
  }) {
    return apiCall(
      () => apiClient.uploadVideo(
        video: video,
        cover: cover,
        title: title,
        description: description,
        categoryId: categoryId,
        tags: tags,
        isPublic: isPublic,
        allowComment: allowComment,
        onSendProgress: onSendProgress,
      ),
      tag: 'VideoAPI.uploadVideo',
    );
  }

  @override
  Task<Either<Failure, void>> auditVideo({
    required int id,
    required int status,
  }) {
    return apiCall(
      () => apiClient.auditVideo(id, {'status': status}),
      tag: 'VideoAPI.auditVideo',
    );
  }

  @override
  Task<Either<Failure, VideoModel>> updateVideo({
    required int id,
    String? title,
    String? description,
    int? categoryId,
    String? tags,
    bool? isPublic,
    bool? allowComment,
  }) {
    final body = <String, dynamic>{
      'title': title,
      'description': description,
      'category_id': categoryId,
      'tags': tags,
      'is_public': isPublic,
      'allow_comment': allowComment,
    };
    return apiCall(
      () => apiClient.updateVideo(id, body),
      tag: 'VideoAPI.updateVideo',
    );
  }

  @override
  Task<Either<Failure, void>> deleteVideo({required int id}) {
    return apiCall(
      () => apiClient.deleteVideo(id),
      tag: 'VideoAPI.deleteVideo',
    );
  }

  @override
  Task<Either<Failure, bool>> updateHistory({
    required int videoId,
    required int position,
    required int duration,
    bool? finished,
  }) {
    // 刚开始播放（进度为0）时不上报，避免触发后端必填项零值校验失败
    if (position <= 0) {
      return Task(() async => right(false));
    }

    final body = {
      'position': position,
      'duration': duration,
      'finished': finished,
    };
    return apiCall(
      () => apiClient.updateHistory(videoId, body),
      tag: 'VideoAPI.updateHistory',
    ).map((either) => either.map((res) => res.finished));
  }

  @override
  Task<Either<Failure, PageData<VideoHistoryModel>>> getWatchHistory({
    required int page,
    required int pageSize,
    bool? finished,
  }) {
    return apiCall(
      () => apiClient.getWatchHistory(page, pageSize, finished),
      tag: 'VideoAPI.getWatchHistory',
    );
  }

  @override
  Task<Either<Failure, void>> deleteHistory({required int id}) {
    return apiCall(
      () => apiClient.deleteHistory(id),
      tag: 'VideoAPI.deleteHistory',
    );
  }

  @override
  Task<Either<Failure, void>> clearHistory() {
    return apiCall(
      () => apiClient.clearHistory(),
      tag: 'VideoAPI.clearHistory',
    );
  }

  @override
  Task<Either<Failure, void>> recordPlay({required int id}) {
    return apiCall(() => apiClient.recordPlay(id), tag: 'VideoAPI.recordPlay');
  }
}
