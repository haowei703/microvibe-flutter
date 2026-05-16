import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/error/exceptions.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/api_response.dart';
import 'package:microvibe/core/network/network_info.dart';
import 'package:microvibe/core/utils/logger_utils.dart';

final networkInfo = getIt<NetworkInfo>();

/// 包装 API 调用，提供统一的错误处理和 ApiResponse 解析。
///
/// 自动剥离 [ApiResponse] 外层包装：
/// - 网络/Dio 异常 → `Left<Failure>`
/// - 业务失败（ApiFailure/ApiError）→ `Left<ServerFailure>`，携带 code 和 message
/// - 业务成功（ApiSuccess）→ `Right<T>`，返回内部数据
///
/// 类型参数：
/// - [T]: ApiResponse 内部数据类型，即最终返回的成功值类型。
///
/// 参数：
/// - [call]: 返回 `Future<ApiResponse<T>>` 的 API 调用函数。
/// - [tag]: 用于日志打印的可选标签
Task<Either<Failure, T>> apiCall<T>(
  Future<ApiResponse<T>> Function() call, {
  String tag = 'API',
}) {
  return Task(() async {
    LoggerUtils.d('📡 [$tag] 开始请求接口...');
    final startTime = DateTime.now();

    if (!await networkInfo.isConnected) {
      LoggerUtils.w('❌ [$tag] 网络检查失败：无网络连接');
      throw NetworkException('无网络连接');
    }

    try {
      final response = await call();
      final duration = DateTime.now().difference(startTime).inMilliseconds;
      final code = response.responseCode;
      final message = response.msg;

      LoggerUtils.i(
        '✅ [$tag] 请求完成，耗时 ${duration}ms，code: $code, message: $message',
      );

      if (response is ApiSuccess<T>) {
        LoggerUtils.d('📦 [$tag] 成功数据: ${response.data}');
        return response.data;
      } else {
        LoggerUtils.w('⚠️ [$tag] 业务失败，code: $code, message: $message');
        throw ServerException(message);
      }
    } catch (e, stack) {
      final duration = DateTime.now().difference(startTime).inMilliseconds;
      LoggerUtils.e('❌ [$tag] 请求异常，耗时 ${duration}ms', e, stack);
      rethrow;
    }
  }).attempt().flatMap((either) {
    return either.fold(
      (exception) => Task.value(
        left(
          exception is NetworkException
              ? NetworkFailure(exception.message)
              : exception is ServerException
              ? ServerFailure(exception.message)
              : exception is DioException
              ? _handleDioError(exception)
              : UnknownFailure('未知错误: ${exception.toString()}'),
        ),
      ),
      (response) => Task.value(right(response)),
    );
  });
}

/// 处理 Dio 异常并转换为 Failure
Failure _handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure('网络连接超时，请检查网络');

    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      final data = error.response?.data;
      final message = data is Map ? data['message'] ?? data['error'] : null;

      if (statusCode == 401) {
        return UnauthorizedFailure(message ?? '未授权，请检查登录状态');
      }
      if (statusCode == 403) {
        return ForbiddenFailure(message ?? '权限不足，拒绝访问');
      }
      if (statusCode == 404) {
        return NotFoundFailure(message ?? '请求资源不存在');
      }

      final code = data is Map ? data['code'] ?? statusCode : statusCode;
      return ServerFailure(message ?? '服务器异常 (Code: $code)');

    case DioExceptionType.connectionError:
      return const NetworkFailure('网络连接失败，请检查网络设置');

    case DioExceptionType.badCertificate:
      return const UnknownFailure('证书验证失败');

    case DioExceptionType.cancel:
      return const UnknownFailure('请求已取消');

    default:
      return UnknownFailure(error.message ?? '未知网络错误');
  }
}
