import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 获取用户视频列表用例
@lazySingleton
class GetUserVideosUseCase
    implements UseCase<PageData<VideoEntity>, GetUserVideosParams> {
  final VideoRepository _repository;

  GetUserVideosUseCase(this._repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(
    GetUserVideosParams params,
  ) {
    return _repository.getUserVideos(
      userId: params.userId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetUserVideosParams {
  final int userId;
  final int page;
  final int pageSize;

  GetUserVideosParams({
    required this.userId,
    this.page = 1,
    this.pageSize = 20,
  });
}
