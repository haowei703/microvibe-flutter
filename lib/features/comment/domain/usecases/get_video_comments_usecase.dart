import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/comment/domain/repositories/comment_repository.dart';

/// 获取视频评论用例
@injectable
class GetVideoCommentsUseCase
    implements UseCase<PageData<CommentEntity>, GetVideoCommentsParams> {
  final CommentRepository repository;

  GetVideoCommentsUseCase(this.repository);

  @override
  Task<Either<Failure, PageData<CommentEntity>>> call(
    GetVideoCommentsParams params,
  ) {
    return repository.getVideoComments(
      videoId: params.videoId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}

/// 获取视频评论参数
class GetVideoCommentsParams extends Equatable {
  final int videoId;
  final int page;
  final int pageSize;

  const GetVideoCommentsParams({
    required this.videoId,
    this.page = 1,
    this.pageSize = 20,
  });

  @override
  List<Object?> get props => [videoId, page, pageSize];
}
