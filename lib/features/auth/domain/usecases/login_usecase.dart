import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

/// Use case for user login
@injectable
class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  @override
  Task<Either<Failure, UserEntity>> call(LoginParams params) {
    return repository.login(
      username: params.username,
      password: params.password,
    );
  }
}

/// Parameters for login use case
class LoginParams extends Equatable {
  final String username;
  final String password;

  const LoginParams({required this.username, required this.password});

  @override
  List<Object> get props => [username, password];
}
