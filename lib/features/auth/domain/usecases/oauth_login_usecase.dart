import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/storage/secure_token_manager.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

/// OAuth 登录用例
/// 接收 Deep Link 回调的 token，保存后获取用户信息
@lazySingleton
class OAuthLoginUseCase implements UseCase<UserEntity, OAuthLoginParams> {
  final AuthRepository _repository;
  final SecureTokenManager _tokenManager;

  OAuthLoginUseCase(this._repository, this._tokenManager);

  @override
  Task<Either<Failure, UserEntity>> call(OAuthLoginParams params) {
    return Task(() async {
      // 1. 保存 token
      await _tokenManager.saveToken(params.token);

      // 2. 使用 token 获取当前用户信息
      final result = await _repository.getCurrentUser().run();

      return result.fold((failure) {
        // 如果获取用户信息失败，清除 token
        _tokenManager.deleteToken();
        return Left(failure);
      }, (user) => Right(user));
    });
  }
}

class OAuthLoginParams {
  final String token;
  final String? userId;

  OAuthLoginParams({required this.token, this.userId});
}
