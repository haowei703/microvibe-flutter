import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = '服务器错误']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = '缓存错误']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = '网络连接失败']);
}

class ValidationFailure extends Failure {
  const ValidationFailure([super.message = '验证失败']);
}

class ApiFailure extends Failure {
  final int code;
  const ApiFailure(this.code, String message) : super(message);

  @override
  List<Object> get props => [message, code];
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = '未授权，请重新登录']);
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure([super.message = '拒绝访问']);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = '资源不存在']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = '未知错误']);
}
