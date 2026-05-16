import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

@injectable
class UpdatePrivacySettingsUseCase
    implements UseCase<UserEntity, UpdatePrivacySettingsParams> {
  final AuthRepository repository;

  UpdatePrivacySettingsUseCase(this.repository);

  @override
  Task<Either<Failure, UserEntity>> call(UpdatePrivacySettingsParams params) {
    return repository.updatePrivacy(
      showFavorites: params.showFavorites,
      showLikes: params.showLikes,
      showFollowing: params.showFollowing,
      showFollowers: params.showFollowers,
    );
  }
}

class UpdatePrivacySettingsParams {
  final bool? showFavorites;
  final bool? showLikes;
  final bool? showFollowing;
  final bool? showFollowers;

  UpdatePrivacySettingsParams({
    this.showFavorites,
    this.showLikes,
    this.showFollowing,
    this.showFollowers,
  });
}
