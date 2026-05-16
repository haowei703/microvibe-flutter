import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

@injectable
class GetCachedUserUseCase implements UseCase<Option<UserEntity>, NoParams> {
  final AuthRepository repository;

  GetCachedUserUseCase(this.repository);

  @override
  Task<Either<Failure, Option<UserEntity>>> call(NoParams params) {
    return repository.getCachedUser();
  }
}
