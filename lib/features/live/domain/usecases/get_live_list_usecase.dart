import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_status.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 获取直播列表用例
class GetLiveListUseCase
    implements UseCase<PageData<LiveStreamEntity>, GetLiveListParams> {
  final LiveRepository repository;

  GetLiveListUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<LiveStreamEntity>>> call(
    GetLiveListParams params,
  ) {
    return repository.getLiveList(
      page: params.page,
      pageSize: params.pageSize,
      status: params.status,
    );
  }
}

class GetLiveListParams extends Equatable {
  final int page;
  final int pageSize;
  final LiveStatus? status;

  const GetLiveListParams({
    required this.page,
    this.pageSize = 20,
    this.status,
  });

  @override
  List<Object?> get props => [page, pageSize, status];
}
