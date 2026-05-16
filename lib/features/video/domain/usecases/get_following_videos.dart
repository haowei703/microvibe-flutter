import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 获取关注的人的视频用例
@injectable
class GetFollowingVideos
    implements UseCase<PageData<VideoEntity>, GetFollowingVideosParams> {
  final VideoRepository repository;

  GetFollowingVideos(this.repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(
    GetFollowingVideosParams params,
  ) {
    return repository.getFollowingVideos(
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetFollowingVideosParams extends Equatable {
  final int page;
  final int pageSize;

  const GetFollowingVideosParams({required this.page, this.pageSize = 20});

  @override
  List<Object> get props => [page, pageSize];
}
