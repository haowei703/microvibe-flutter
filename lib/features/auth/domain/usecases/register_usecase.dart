import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

/// Use case for user registration
@injectable
class RegisterUseCase implements UseCase<UserEntity, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Task<Either<Failure, UserEntity>> call(RegisterParams params) {
    return repository.register(
      username: params.username,
      email: params.email,
      password: params.password,
      nickname: params.nickname,
    );
  }
}

/// Parameters for register use case
class RegisterParams extends Equatable {
  final String username;
  final String email;
  final String password;
  final String? nickname;

  const RegisterParams({
    required this.username,
    required this.email,
    required this.password,
    this.nickname,
  });

  @override
  List<Object?> get props => [username, email, password, nickname];
}
