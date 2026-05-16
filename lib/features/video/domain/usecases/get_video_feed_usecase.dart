import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 获取视频流用例
@injectable
class GetVideoFeedUseCase
    implements UseCase<PageData<VideoEntity>, GetVideoFeedParams> {
  final VideoRepository repository;

  GetVideoFeedUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(GetVideoFeedParams params) {
    return repository.getVideoFeed(
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetVideoFeedParams extends Equatable {
  final int page;
  final int pageSize;

  const GetVideoFeedParams({required this.page, required this.pageSize});

  @override
  List<Object> get props => [page, pageSize];
}
