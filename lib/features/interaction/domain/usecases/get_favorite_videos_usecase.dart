import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/interaction/domain/repositories/interaction_repository.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:dartz/dartz.dart';

/// 获取用户收藏的视频列表用例
@injectable
class GetFavoriteVideosUseCase
    implements UseCase<PageData<VideoEntity>, GetFavoriteVideosParams> {
  final InteractionRepository _repository;

  GetFavoriteVideosUseCase(this._repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(
    GetFavoriteVideosParams params,
  ) {
    return _repository.getFavoriteVideos(
      userId: params.userId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetFavoriteVideosParams extends Equatable {
  final int userId;
  final int page;
  final int pageSize;

  const GetFavoriteVideosParams({
    required this.userId,
    required this.page,
    required this.pageSize,
  });

  @override
  List<Object> get props => [userId, page, pageSize];
}
