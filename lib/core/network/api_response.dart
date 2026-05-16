import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

/// 统一的 API 响应模型
@Freezed(genericArgumentFactories: true)
sealed class ApiResponse<T> with _$ApiResponse<T> {
  const ApiResponse._();

  /// 成功响应
  const factory ApiResponse.success({
    required int code,
    required String message,
    required T data,
  }) = ApiSuccess<T>;

  /// 业务失败响应
  const factory ApiResponse.failure({
    required int code,
    required String message,
    T? data,
  }) = ApiFailure<T>;

  /// 异常错误响应
  const factory ApiResponse.error({
    required int code,
    required String message,
    T? data,
  }) = ApiError<T>;

  /// JSON 序列化工厂方法
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  /// 是否成功
  bool get isSuccess => this is ApiSuccess<T>;

  /// 获取消息
  String get msg => when(
    success: (_, message, _) => message,
    failure: (_, message, _) => message,
    error: (_, message, _) => message,
  );

  /// 获取响应代码
  int get responseCode => when(
    success: (code, _, _) => code,
    failure: (code, _, _) => code,
    error: (code, _, _) => code,
  );

  /// 获取数据（可能为空）
  T? get dataOrNull => when(
    success: (_, _, data) => data,
    failure: (_, _, data) => data,
    error: (_, _, data) => data,
  );
}
