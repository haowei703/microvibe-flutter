import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

/// 获取朋友（双向关注）的视频用例
@injectable
class GetFriendsVideos
    implements UseCase<PageData<VideoEntity>, GetFriendsVideosParams> {
  final VideoRepository repository;

  GetFriendsVideos(this.repository);

  @override
  Task<Either<Failure, PageData<VideoEntity>>> call(
    GetFriendsVideosParams params,
  ) {
    return repository.getFriendsVideos(
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

class GetFriendsVideosParams extends Equatable {
  final int page;
  final int pageSize;

  const GetFriendsVideosParams({required this.page, this.pageSize = 20});

  @override
  List<Object> get props => [page, pageSize];
}
