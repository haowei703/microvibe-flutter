import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/auth/domain/entities/visitor_entity.dart';

/// Abstract repository interface for authentication operations
/// Implemented by the data layer
/// 使用 Task<Either<Failure, T>> 以支持函数式编程范式
abstract class AuthRepository {
  /// Register a new user
  Task<Either<Failure, UserEntity>> register({
    required String username,
    required String email,
    required String password,
    String? nickname,
  });

  /// Login with username and password
  Task<Either<Failure, UserEntity>> login({
    required String username,
    required String password,
  });

  /// Get current authenticated user
  Task<Either<Failure, UserEntity>> getCurrentUser();

  /// Get user by ID
  Task<Either<Failure, UserEntity>> getUserById(int userId);

  /// 获取本地缓存的用户信息
  Task<Either<Failure, Option<UserEntity>>> getCachedUser();

  /// Logout current user (clear local token)
  Task<Either<Failure, void>> logout();

  /// Check if user is currently authenticated (has valid token)
  Task<bool> isAuthenticated();

  /// Get stored authentication token
  Task<String?> getToken();

  /// OAuth login (Google, Apple, etc.)
  Task<Either<Failure, UserEntity>> oauthLogin({
    required String provider,
    required String accessToken,
  });

  /// Update user profile information
  Task<Either<Failure, UserEntity>> updateProfile({
    String? nickname,
    String? bio,
    String? avatar,
    String? backgroundImage,
    int? gender,
    DateTime? birthdate,
    String? province,
    String? city,
  });

  /// Update user privacy settings
  Task<Either<Failure, UserEntity>> updatePrivacy({
    bool? showFavorites,
    bool? showLikes,
    bool? showFollowing,
    bool? showFollowers,
  });

  /// Upload an image file for user profile
  Task<Either<Failure, String>> uploadImage(dynamic imageSource);

  /// 获取之前谁看过我的记录
  Task<Either<Failure, PageData<VisitorEntity>>> getVisitors({
    required int page,
    required int pageSize,
  });

  /// 获取我看过谁的记录
  Task<Either<Failure, PageData<VisitorEntity>>> getVisited({
    required int page,
    required int pageSize,
  });
}
