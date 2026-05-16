import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/interaction/domain/repositories/interaction_repository.dart';
import 'package:dartz/dartz.dart';

/// 收藏/取消收藏视频用例
@injectable
class FavoriteVideoUseCase implements UseCase<void, FavoriteVideoParams> {
  final InteractionRepository _repository;

  FavoriteVideoUseCase(this._repository);

  @override
  Task<Either<Failure, void>> call(FavoriteVideoParams params) {
    return params.isFavorite
        ? _repository.favoriteVideo(params.videoId)
        : _repository.unfavoriteVideo(params.videoId);
  }
}

class FavoriteVideoParams extends Equatable {
  final int videoId;
  final bool isFavorite;

  const FavoriteVideoParams({required this.videoId, required this.isFavorite});

  @override
  List<Object> get props => [videoId, isFavorite];
}
