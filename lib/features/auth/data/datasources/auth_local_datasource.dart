import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/storage/secure_token_manager.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';

/// Local data source for authentication tokens using SecureTokenManager
abstract class AuthLocalDataSource {
  /// Save authentication token
  Task<Either<Failure, Unit>> saveToken(String token);

  /// Get saved authentication token
  Task<Either<Failure, Option<String>>> getToken();

  /// Delete authentication token
  Task<Either<Failure, Unit>> deleteToken();

  /// Check if user is authenticated (has token)
  Task<bool> isAuthenticated();

  /// Save user information
  Task<Either<Failure, Unit>> saveUser(UserModel user);

  /// Get saved user information
  Task<Either<Failure, Option<UserModel>>> getUser();

  /// Delete saved user information
  Task<Either<Failure, Unit>> deleteUser();
}

/// Implementation of AuthLocalDataSource using SecureTokenManager
@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureTokenManager tokenManager;

  AuthLocalDataSourceImpl(this.tokenManager);

  @override
  Task<Either<Failure, Unit>> saveToken(String token) {
    return Task(() async {
      try {
        await tokenManager.saveToken(token);
        return const Right(unit);
      } catch (e) {
        return Left(CacheFailure('保存令牌错误: ${e.toString()}'));
      }
    });
  }

  @override
  Task<Either<Failure, Option<String>>> getToken() {
    return Task(() async {
      try {
        final token = await tokenManager.getToken();
        return Right(optionOf(token));
      } catch (e) {
        return Left(CacheFailure('获取令牌错误: ${e.toString()}'));
      }
    });
  }

  @override
  Task<Either<Failure, Unit>> deleteToken() {
    return Task(() async {
      try {
        await tokenManager.deleteToken();
        return const Right(unit);
      } catch (e) {
        return Left(CacheFailure('删除令牌错误: ${e.toString()}'));
      }
    });
  }

  @override
  Task<bool> isAuthenticated() {
    return Task(() async {
      try {
        final token = await tokenManager.getToken();
        return token != null && token.isNotEmpty;
      } catch (e) {
        return false;
      }
    });
  }

  @override
  Task<Either<Failure, Unit>> saveUser(UserModel user) {
    return Task(() async {
      try {
        final jsonStr = json.encode(user.toJson());
        await tokenManager.saveUserJson(jsonStr);
        return const Right(unit);
      } catch (e) {
        return Left(CacheFailure('保存用户信息错误: ${e.toString()}'));
      }
    });
  }

  @override
  Task<Either<Failure, Option<UserModel>>> getUser() {
    return Task(() async {
      try {
        final jsonStr = await tokenManager.getUserJson();
        if (jsonStr == null) return const Right(None());
        final user = UserModel.fromJson(json.decode(jsonStr));
        return Right(Some(user));
      } catch (e) {
        return Left(CacheFailure('获取用户信息错误: ${e.toString()}'));
      }
    });
  }

  @override
  Task<Either<Failure, Unit>> deleteUser() {
    return Task(() async {
      try {
        await tokenManager.deleteUserJson();
        return const Right(unit);
      } catch (e) {
        return Left(CacheFailure('删除用户信息错误: ${e.toString()}'));
      }
    });
  }

  /// Save refresh token (for future use)
  Task<Either<Failure, Unit>> saveRefreshToken(String refreshToken) {
    return Task(() async {
      // 暂时不实现 refresh token 的单独存储，或者如果需要可以扩展 SecureTokenManager
      // 为了符合对外暴露三个核心方法的要求，这里直接返回成功或者未来视情况处理
      return const Right(unit);
    });
  }

  /// Get refresh token (for future use)
  Task<Either<Failure, Option<String>>> getRefreshToken() {
    return Task(() async {
      // 暂时返回空
      return const Right(None());
    });
  }
}
