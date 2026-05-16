import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@injectable
class DeleteVideoHistory implements UseCase<void, DeleteVideoHistoryParams> {
  final VideoRepository repository;

  DeleteVideoHistory(this.repository);

  @override
  Task<Either<Failure, void>> call(DeleteVideoHistoryParams params) {
    return repository.deleteHistory(id: params.id);
  }
}

class DeleteVideoHistoryParams extends Equatable {
  final int id;

  const DeleteVideoHistoryParams({required this.id});

  @override
  List<Object> get props => [id];
}
