import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

/// Use case for user logout
@injectable
class LogoutUseCase implements UseCase<void, NoParams> {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(NoParams params) {
    return repository.logout();
  }
}
