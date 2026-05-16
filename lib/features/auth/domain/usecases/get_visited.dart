import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/entities/visitor_entity.dart';
import 'package:microvibe/features/auth/domain/repositories/auth_repository.dart';

@injectable
class GetVisited implements UseCase<PageData<VisitorEntity>, GetVisitedParams> {
  final AuthRepository repository;

  GetVisited(this.repository);

  @override
  Task<Either<Failure, PageData<VisitorEntity>>> call(GetVisitedParams params) {
    return repository.getVisited(page: params.page, pageSize: params.pageSize);
  }
}

class GetVisitedParams extends Equatable {
  final int page;
  final int pageSize;

  const GetVisitedParams({required this.page, this.pageSize = 20});

  @override
  List<Object> get props => [page, pageSize];
}
