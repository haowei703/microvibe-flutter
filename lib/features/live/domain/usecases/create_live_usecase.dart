import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';
import 'package:microvibe/features/live/domain/repositories/live_repository.dart';

/// 创建直播间用例
class CreateLiveUseCase implements UseCase<LiveStreamEntity, CreateLiveParams> {
  final LiveRepository repository;

  CreateLiveUseCase(this.repository);

  @override
  Task<Either<Failure, LiveStreamEntity>> call(CreateLiveParams params) {
    return repository.createLive(
      title: params.title,
      description: params.description,
      cover: params.cover,
      categoryId: params.categoryId,
      isVertical: params.isVertical,
    );
  }
}

class CreateLiveParams extends Equatable {
  final String title;
  final String? description;
  final String? cover;
  final int? categoryId;
  final bool isVertical;

  const CreateLiveParams({
    required this.title,
    this.description,
    this.cover,
    this.categoryId,
    this.isVertical = false,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    cover,
    categoryId,
    isVertical,
  ];
}
