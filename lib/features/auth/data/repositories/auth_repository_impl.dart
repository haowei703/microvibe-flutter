import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:microvibe/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:microvibe/features/auth/data/models/login_request.dart';
import 'package:microvibe/features/auth/data/models/oauth_request.dart';
import 'package:microvibe/features/auth/data/models/register_request.dart';
import 'package:microvibe/features/auth/data/models/update_profile_request.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/auth/domain/entities/visitor_entity.dart';
import 'package:dio/dio.dart';
import 'dart:io';

/// Implementation of AuthRepository
/// Coordinates between remote and local data sources using functional patterns
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Task<Either<Failure, UserEntity>> register({
    required String username,
    required String email,
    required String password,
    String? nickname,
  }) {
    return Task(() async {
      final request = RegisterRequest(
        username: username,
        email: email,
        password: password,
        nickname: nickname,
      );

      final result = await remoteDataSource.register(request).run();

      return result.fold((failure) => Left(failure), (response) async {
        final saveResult = await localDataSource
            .saveToken(response.token)
            .run();
        return saveResult.fold((cacheFailure) => Left(cacheFailure), (_) async {
          await localDataSource.saveUser(response.user).run();
          return Right(response.user.toEntity());
        });
      });
    });
  }

  @override
  Task<Either<Failure, UserEntity>> login({
    required String username,
    required String password,
  }) {
    return Task(() async {
      final request = LoginRequest(username: username, password: password);

      final result = await remoteDataSource.login(request).run();

      return result.fold((failure) => Left(failure), (response) async {
        final saveResult = await localDataSource
            .saveToken(response.token)
            .run();
        return saveResult.fold((cacheFailure) => Left(cacheFailure), (_) async {
          await localDataSource.saveUser(response.user).run();
          return Right(response.user.toEntity());
        });
      });
    });
  }

  @override
  Task<Either<Failure, UserEntity>> getCurrentUser() {
    return Task(() async {
      final remoteEither = await remoteDataSource.getCurrentUser().run();

      return remoteEither.fold((failure) => Left(failure), (model) async {
        // 刷新本地缓存
        await localDataSource.saveUser(model).run();
        return Right(model.toEntity());
      });
    });
  }

  @override
  Task<Either<Failure, UserEntity>> getUserById(int userId) {
    return remoteDataSource
        .getUserById(userId)
        .map((either) => either.map((model) => model.toEntity()));
  }

  @override
  Task<Either<Failure, Option<UserEntity>>> getCachedUser() {
    return Task(() async {
      final result = await localDataSource.getUser().run();
      return result.map((option) => option.map((model) => model.toEntity()));
    });
  }

  @override
  Task<Either<Failure, void>> logout() {
    return Task(() async {
      await localDataSource.deleteUser().run();
      return await localDataSource.deleteToken().run();
    });
  }

  @override
  Task<bool> isAuthenticated() {
    return localDataSource.isAuthenticated();
  }

  @override
  Task<String?> getToken() {
    return Task(() async {
      final tokenEither = await localDataSource.getToken().run();
      return tokenEither.fold(
        (_) => null,
        (option) => option.fold(() => null, (token) => token),
      );
    });
  }

  @override
  Task<Either<Failure, UserEntity>> oauthLogin({
    required String provider,
    required String accessToken,
  }) {
    return Task(() async {
      final request = OAuthRequest(
        provider: provider,
        accessToken: accessToken,
      );

      final result = await remoteDataSource.oauthLogin(request).run();

      return await result.fold((failure) async => Left(failure), (
        response,
      ) async {
        final saveResult = await localDataSource
            .saveToken(response.token)
            .run();
        return await saveResult.fold(
          (cacheFailure) async => Left(cacheFailure),
          (_) async {
            await localDataSource.saveUser(response.user).run();
            return Right(response.user.toEntity());
          },
        );
      });
    });
  }

  @override
  Task<Either<Failure, UserEntity>> updateProfile({
    String? nickname,
    String? bio,
    String? avatar,
    String? backgroundImage,
    int? gender,
    DateTime? birthdate,
    String? province,
    String? city,
  }) {
    return Task(() async {
      final request = UpdateProfileRequest(
        nickname: nickname,
        bio: bio,
        avatar: avatar,
        backgroundImage: backgroundImage,
        gender: gender,
        birthdate: birthdate,
        province: province,
        city: city,
      );

      final remoteEither = await remoteDataSource.updateProfile(request).run();

      return await remoteEither.fold((failure) async => Left(failure), (
        model,
      ) async {
        await localDataSource.saveUser(model).run();
        return Right(model.toEntity());
      });
    });
  }

  @override
  Task<Either<Failure, UserEntity>> updatePrivacy({
    bool? showFavorites,
    bool? showLikes,
    bool? showFollowing,
    bool? showFollowers,
  }) {
    return Task(() async {
      final request = UpdateProfileRequest(
        showFavorites: showFavorites,
        showLikes: showLikes,
        showFollowing: showFollowing,
        showFollowers: showFollowers,
      );

      final remoteEither = await remoteDataSource.updatePrivacy(request).run();

      return await remoteEither.fold((failure) async => Left(failure), (
        model,
      ) async {
        await localDataSource.saveUser(model).run();
        return Right(model.toEntity());
      });
    });
  }

  @override
  Task<Either<Failure, String>> uploadImage(dynamic imageSource) {
    return Task(() async {
      try {
        File file;
        if (imageSource is String) {
          file = File(imageSource);
        } else if (imageSource is File) {
          file = imageSource;
        } else {
          return const Left(UnknownFailure('无效的图片源类型'));
        }

        if (!await file.exists()) {
          return const Left(UnknownFailure('图片文件不存在'));
        }

        final multipartFile = await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        );

        return await remoteDataSource.uploadImage(multipartFile).run();
      } catch (e) {
        return Left(UnknownFailure('图片上传预处理失败: $e'));
      }
    });
  }

  @override
  Task<Either<Failure, PageData<VisitorEntity>>> getVisitors({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getVisitors(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }

  @override
  Task<Either<Failure, PageData<VisitorEntity>>> getVisited({
    required int page,
    required int pageSize,
  }) {
    return remoteDataSource
        .getVisited(page: page, pageSize: pageSize)
        .map(
          (either) => either.map(
            (result) => PageData(
              list: result.list.map((m) => m.toEntity()).toList(),
              total: result.total,
              page: result.page,
              pageSize: result.pageSize,
            ),
          ),
        );
  }
}
