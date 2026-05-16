import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/utils/api_helper.dart';
import 'package:microvibe/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:microvibe/features/auth/data/models/auth_response.dart';
import 'package:microvibe/features/auth/data/models/login_request.dart';
import 'package:microvibe/features/auth/data/models/oauth_request.dart';
import 'package:microvibe/features/auth/data/models/register_request.dart';
import 'package:microvibe/features/auth/data/models/update_profile_request.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:microvibe/features/auth/data/models/visitor_model.dart';
import 'package:microvibe/features/auth/data/models/upload_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_remote_datasource_impl.g.dart';

/// Retrofit API client for authentication endpoints
@RestApi()
abstract class AuthApiClient {
  factory AuthApiClient(Dio dio, {String baseUrl}) = _AuthApiClient;

  /// Register a new user
  @POST('/api/v1/auth/register')
  Future<ApiResponse<AuthResponse>> register(@Body() RegisterRequest request);

  /// Login with credentials
  @POST('/api/v1/auth/login')
  Future<ApiResponse<AuthResponse>> login(@Body() LoginRequest request);

  /// Get current user
  @GET('/api/v1/users/me')
  Future<ApiResponse<UserModel>> getCurrentUser();

  /// Get user by ID
  @GET('/api/v1/users/{id}')
  Future<ApiResponse<UserModel>> getUserById(@Path('id') int userId);

  @PUT('/api/v1/users/me')
  Future<ApiResponse<void>> updateProfile(@Body() UpdateProfileRequest request);

  @PUT('/api/v1/users/me/privacy')
  Future<ApiResponse<void>> updatePrivacy(@Body() UpdateProfileRequest request);

  /// Upload image
  @POST('/api/v1/upload/image')
  @MultiPart()
  Future<ApiResponse<UploadResponse>> uploadImage(
    @Part(name: 'image') MultipartFile file,
  );

  /// OAuth login
  @POST('/api/v1/auth/oauth')
  Future<ApiResponse<AuthResponse>> oauthLogin(@Body() OAuthRequest request);

  @GET('/api/v1/users/me/visitors')
  Future<ApiResponse<PageData<VisitorModel>>> getVisitors(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );

  @GET('/api/v1/users/me/visited')
  Future<ApiResponse<PageData<VisitorModel>>> getVisited(
    @Query('page') int page,
    @Query('page_size') int pageSize,
  );
}

/// Implementation of AuthRemoteDataSource using Retrofit
@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiClient apiClient;

  AuthRemoteDataSourceImpl(Dio dio) : apiClient = AuthApiClient(dio);

  @override
  Task<Either<Failure, AuthResponse>> register(RegisterRequest request) {
    return apiCall(() => apiClient.register(request));
  }

  @override
  Task<Either<Failure, AuthResponse>> login(LoginRequest request) {
    return apiCall(() => apiClient.login(request));
  }

  @override
  Task<Either<Failure, UserModel>> getCurrentUser() {
    return apiCall(() => apiClient.getCurrentUser());
  }

  @override
  Task<Either<Failure, UserModel>> getUserById(int userId) {
    return apiCall(() => apiClient.getUserById(userId));
  }

  @override
  Task<Either<Failure, UserModel>> updateProfile(UpdateProfileRequest request) {
    return apiCall(
      () => apiClient.updateProfile(request),
    ).flatMap((_) => apiCall(() => apiClient.getCurrentUser()));
  }

  @override
  Task<Either<Failure, UserModel>> updatePrivacy(UpdateProfileRequest request) {
    return apiCall(
      () => apiClient.updatePrivacy(request),
    ).flatMap((_) => apiCall(() => apiClient.getCurrentUser()));
  }

  @override
  Task<Either<Failure, String>> uploadImage(MultipartFile file) {
    return apiCall(
      () => apiClient.uploadImage(file),
    ).map((either) => either.map((response) => response.url));
  }

  @override
  Task<Either<Failure, AuthResponse>> oauthLogin(OAuthRequest request) {
    return apiCall(() => apiClient.oauthLogin(request));
  }

  @override
  Task<Either<Failure, PageData<VisitorModel>>> getVisitors({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getVisitors(page, pageSize),
      tag: 'AuthAPI.getVisitors',
    );
  }

  @override
  Task<Either<Failure, PageData<VisitorModel>>> getVisited({
    required int page,
    required int pageSize,
  }) {
    return apiCall(
      () => apiClient.getVisited(page, pageSize),
      tag: 'AuthAPI.getVisited',
    );
  }
}
