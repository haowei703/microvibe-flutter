import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 获取当前用户视频列表用例
@lazySingleton
class GetMyVideosUseCase
    implements UseCase<PageData<VideoEntity>, GetMyVideosParams> {
  final VideoRepository _repository;

  GetMyVideosUseCase(this._repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(GetMyVideosParams params) {
    return _repository.getMyVideos(
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetMyVideosParams {
  final int page;
  final int pageSize;

  GetMyVideosParams({this.page = 1, this.pageSize = 20});
}
