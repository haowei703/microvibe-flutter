import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 获取推荐视频用例
@injectable
class GetRecommendedVideos
    implements UseCase<PageData<VideoEntity>, GetRecommendedVideosParams> {
  final VideoRepository repository;

  GetRecommendedVideos(this.repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(
    GetRecommendedVideosParams params,
  ) {
    return repository.getRecommendedVideos(
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetRecommendedVideosParams extends Equatable {
  final int page;
  final int pageSize;

  const GetRecommendedVideosParams({required this.page, this.pageSize = 20});

  @override
  List<Object> get props => [page, pageSize];
}
