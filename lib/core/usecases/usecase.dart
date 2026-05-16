import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:microvibe/core/error/failures.dart';

/// 统一的 UseCase 基类
/// 使用 Task<Either<Failure, T>> 以支持函数式组合与延迟执行
abstract class UseCase<T, Params> {
  Task<Either<Failure, T>> call(Params params);
}

/// 同步的 UseCase 基类
abstract class SyncUseCase<T, Params> {
  Either<Failure, T> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
