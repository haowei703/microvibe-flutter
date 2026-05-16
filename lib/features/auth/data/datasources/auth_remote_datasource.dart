import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/auth/data/models/auth_response.dart';
import 'package:microvibe/features/auth/data/models/login_request.dart';
import 'package:microvibe/features/auth/data/models/oauth_request.dart';
import 'package:microvibe/features/auth/data/models/register_request.dart';
import 'package:microvibe/features/auth/data/models/update_profile_request.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:microvibe/features/auth/data/models/visitor_model.dart';

/// Abstract interface for remote authentication data source
/// 使用 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class AuthRemoteDataSource {
  /// Register a new user
  Task<Either<Failure, AuthResponse>> register(RegisterRequest request);

  /// Login with credentials
  Task<Either<Failure, AuthResponse>> login(LoginRequest request);

  /// Get current user data using authentication token
  Task<Either<Failure, UserModel>> getCurrentUser();

  /// Get user by ID
  Task<Either<Failure, UserModel>> getUserById(int userId);

  /// OAuth login (Google, Apple, etc.)
  Task<Either<Failure, AuthResponse>> oauthLogin(OAuthRequest request);

  /// Update user profile data
  Task<Either<Failure, UserModel>> updateProfile(UpdateProfileRequest request);

  /// Update user privacy settings
  Task<Either<Failure, UserModel>> updatePrivacy(UpdateProfileRequest request);

  /// Upload image to server
  Task<Either<Failure, String>> uploadImage(MultipartFile file);

  /// 获取访客列表 (谁看过我)
  Task<Either<Failure, PageData<VisitorModel>>> getVisitors({
    required int page,
    required int pageSize,
  });

  /// 获取访问记录 (我看过谁)
  Task<Either<Failure, PageData<VisitorModel>>> getVisited({
    required int page,
    required int pageSize,
  });
}
