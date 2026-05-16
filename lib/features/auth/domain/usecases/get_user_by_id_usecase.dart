import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

/// Use case for getting a user by their ID
@injectable
class GetUserByIdUseCase implements UseCase<UserEntity, GetUserByIdParams> {
  final AuthRepository repository;

  GetUserByIdUseCase(this.repository);

  @override
  Task<Either<Failure, UserEntity>> call(GetUserByIdParams params) {
    return repository.getUserById(params.userId);
  }
}

class GetUserByIdParams extends Equatable {
  final int userId;

  const GetUserByIdParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
