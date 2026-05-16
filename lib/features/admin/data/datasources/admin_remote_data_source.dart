import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';

part 'admin_remote_data_source.g.dart';

@RestApi()
abstract class AdminApiClient {
  factory AdminApiClient(Dio dio, {String baseUrl}) = _AdminApiClient;

  // 视频管理列表
  @GET('/api/v1/admin/videos')
  Future<ApiResponse<PageData<VideoModel>>> getAdminVideos(
    @Query('status') int? status,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  // 用户管理列表
  @GET('/api/v1/admin/users')
  Future<ApiResponse<PageData<UserModel>>> getAdminUsers(
    @Query('query') String? query,
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  // 热搜维护列表 - 使用 dynamic 避免 Map.fromJson 报错
  @GET('/api/v1/admin/search/hot')
  Future<ApiResponse<List<dynamic>>> getAdminHotSearch();

  // 举报记录列表 - 使用 dynamic 避免 Map.fromJson 报错
  @GET('/api/v1/admin/reports')
  Future<ApiResponse<PageData<dynamic>>> getAdminReports(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  // 内容审核与强制下架
  @POST('/api/v1/admin/videos/{id}/audit')
  Future<ApiResponse<void>> auditVideo(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @POST('/api/v1/admin/comments/{id}/audit')
  Future<ApiResponse<void>> auditComment(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  // 用户管控
  @POST('/api/v1/admin/users/{id}/status')
  Future<ApiResponse<void>> updateUserStatus(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  // 推荐干预与置顶
  @POST('/api/v1/admin/videos/{id}/top')
  Future<ApiResponse<void>> setVideoTop(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @POST('/api/v1/admin/videos/{id}/weight')
  Future<ApiResponse<void>> setVideoWeight(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  // 搜索与热搜维护
  @DELETE('/api/v1/admin/search/hot')
  Future<ApiResponse<void>> deleteHotSearch(@Query('keyword') String keyword);

  @POST('/api/v1/admin/search/hot/weight')
  Future<ApiResponse<void>> updateHotSearchWeight(
    @Body() Map<String, dynamic> body,
  );
}

abstract class AdminRemoteDataSource {
  Task<Either<Failure, PageData<VideoModel>>> getAdminVideos({
    int? status,
    int page = 1,
    int pageSize = 20,
  });
  Task<Either<Failure, PageData<UserModel>>> getAdminUsers({
    String? query,
    int page = 1,
    int pageSize = 20,
  });
  Task<Either<Failure, List<Map<String, dynamic>>>> getAdminHotSearch();
  Task<Either<Failure, PageData<Map<String, dynamic>>>> getAdminReports({
    int page = 1,
    int pageSize = 20,
  });

  Task<Either<Failure, void>> auditVideo(int id, int status);
  Task<Either<Failure, void>> auditComment(int id, int status);
  Task<Either<Failure, void>> updateUserStatus(int id, int status);
  Task<Either<Failure, void>> setVideoTop(int id, bool isTop);
  Task<Either<Failure, void>> setVideoWeight(int id, double weight);
  Task<Either<Failure, void>> deleteHotSearch(String keyword);
  Task<Either<Failure, void>> updateHotSearchWeight(String keyword, int weight);
}

@LazySingleton(as: AdminRemoteDataSource)
class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  final AdminApiClient apiClient;

  AdminRemoteDataSourceImpl(Dio dio) : apiClient = AdminApiClient(dio);

  @override
  Task<Either<Failure, PageData<VideoModel>>> getAdminVideos({
    int? status,
    int page = 1,
    int pageSize = 20,
  }) {
    return apiCall(
      () => apiClient.getAdminVideos(status, page, pageSize),
      tag: 'Admin.getAdminVideos',
    );
  }

  @override
  Task<Either<Failure, PageData<UserModel>>> getAdminUsers({
    String? query,
    int page = 1,
    int pageSize = 20,
  }) {
    return apiCall(
      () => apiClient.getAdminUsers(query, page, pageSize),
      tag: 'Admin.getAdminUsers',
    );
  }

  @override
  Task<Either<Failure, List<Map<String, dynamic>>>> getAdminHotSearch() {
    return apiCall(
      () => apiClient.getAdminHotSearch(),
      tag: 'Admin.getAdminHotSearch',
    ).map((either) {
      return either.map(
        (list) => list.map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    });
  }

  @override
  Task<Either<Failure, PageData<Map<String, dynamic>>>> getAdminReports({
    int page = 1,
    int pageSize = 20,
  }) {
    return apiCall(
      () => apiClient.getAdminReports(page, pageSize),
      tag: 'Admin.getAdminReports',
    ).map((either) {
      return either.map((pageData) {
        return PageData<Map<String, dynamic>>(
          list: pageData.list
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList(),
          total: pageData.total,
          page: pageData.page,
          pageSize: pageData.pageSize,
        );
      });
    });
  }

  @override
  Task<Either<Failure, void>> auditVideo(int id, int status) {
    return apiCall(
      () => apiClient.auditVideo(id, {'status': status}),
      tag: 'Admin.auditVideo',
    );
  }

  @override
  Task<Either<Failure, void>> auditComment(int id, int status) {
    return apiCall(
      () => apiClient.auditComment(id, {'status': status}),
      tag: 'Admin.auditComment',
    );
  }

  @override
  Task<Either<Failure, void>> updateUserStatus(int id, int status) {
    return apiCall(
      () => apiClient.updateUserStatus(id, {'status': status}),
      tag: 'Admin.updateUserStatus',
    );
  }

  @override
  Task<Either<Failure, void>> setVideoTop(int id, bool isTop) {
    return apiCall(
      () => apiClient.setVideoTop(id, {'is_top': isTop}),
      tag: 'Admin.setVideoTop',
    );
  }

  @override
  Task<Either<Failure, void>> setVideoWeight(int id, double weight) {
    return apiCall(
      () => apiClient.setVideoWeight(id, {'hot_score': weight}),
      tag: 'Admin.setVideoWeight',
    );
  }

  @override
  Task<Either<Failure, void>> deleteHotSearch(String keyword) {
    return apiCall(
      () => apiClient.deleteHotSearch(keyword),
      tag: 'Admin.deleteHotSearch',
    );
  }

  @override
  Task<Either<Failure, void>> updateHotSearchWeight(
    String keyword,
    int weight,
  ) {
    return apiCall(
      () => apiClient.updateHotSearchWeight({
        'keyword': keyword,
        'count': weight,
      }),
      tag: 'Admin.updateHotSearchWeight',
    );
  }
}
