import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/repositories/video_repository.dart';

@lazySingleton
class AuditVideoUseCase implements UseCase<void, AuditVideoParams> {
  final VideoRepository repository;

  AuditVideoUseCase(this.repository);

  @override
  Task<Either<Failure, void>> call(AuditVideoParams params) {
    return repository.auditVideo(id: params.id, status: params.status);
  }
}

class AuditVideoParams extends Equatable {
  final int id;
  final int status;

  const AuditVideoParams({required this.id, required this.status});

  @override
  List<Object> get props => [id, status];
}
