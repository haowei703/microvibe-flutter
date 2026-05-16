import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

@injectable
class UpdateUserProfileUseCase
    implements UseCase<UserEntity, UpdateUserProfileParams> {
  final AuthRepository repository;

  UpdateUserProfileUseCase(this.repository);

  @override
  Task<Either<Failure, UserEntity>> call(UpdateUserProfileParams params) {
    return repository.updateProfile(
      nickname: params.nickname,
      bio: params.bio,
      avatar: params.avatar,
      backgroundImage: params.backgroundImage,
      gender: params.gender,
      birthdate: params.birthdate,
      province: params.province,
      city: params.city,
    );
  }
}

class UpdateUserProfileParams {
  final String? nickname;
  final String? bio;
  final String? avatar;
  final String? backgroundImage;
  final int? gender;
  final DateTime? birthdate;
  final String? province;
  final String? city;

  UpdateUserProfileParams({
    this.nickname,
    this.bio,
    this.avatar,
    this.backgroundImage,
    this.gender,
    this.birthdate,
    this.province,
    this.city,
  });
}
