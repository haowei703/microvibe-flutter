import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

@injectable
class UploadImageUseCase implements UseCase<String, dynamic> {
  final AuthRepository repository;

  UploadImageUseCase(this.repository);

  @override
  Task<Either<Failure, String>> call(dynamic imageSource) {
    return repository.uploadImage(imageSource);
  }
}
