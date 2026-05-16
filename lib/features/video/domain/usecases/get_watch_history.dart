import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/entities/video_history_entity.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@injectable
class GetWatchHistory
    implements UseCase<PageData<VideoHistoryEntity>, GetWatchHistoryParams> {
  final VideoRepository repository;

  GetWatchHistory(this.repository);

  @override
  Task<Either<Failure, PageData<VideoHistoryEntity>>> call(
    GetWatchHistoryParams params,
  ) {
    return repository.getWatchHistory(
      page: params.page,
      pageSize: params.pageSize,
      finished: params.finished,
    );
  }
}

class GetWatchHistoryParams extends Equatable {
  final int page;
  final int pageSize;
  final bool? finished;

  const GetWatchHistoryParams({
    required this.page,
    this.pageSize = 20,
    this.finished,
  });

  @override
  List<Object?> get props => [page, pageSize, finished];
}
