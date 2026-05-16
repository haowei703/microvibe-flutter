import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// 响应拦截器：为 ApiResponse 反序列化添加 runtimeType 字段
///
/// runtimeType 规则：
/// - success: HTTP 200 且内部 code 为 0 或 200
/// - failure: HTTP 200 但内部 code 不为 0/200（业务失败）
/// - error:   HTTP 非 200，或网络/解析异常
@lazySingleton
class ResponseInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final data = response.data;
    final httpCode = response.statusCode ?? 0;

    // 如果数据是 Map 且包含 code 字段（标准后端响应格式）
    if (data is Map<String, dynamic> && data.containsKey('code')) {
      final innerCode = data['code'];
      final isHttpSuccess = httpCode == 200;
      final isInnerSuccess =
          innerCode == 0 ||
          innerCode == '0' ||
          innerCode == 200 ||
          innerCode == '200';

      if (isHttpSuccess && isInnerSuccess) {
        data['runtimeType'] = 'success';
      } else if (isHttpSuccess && !isInnerSuccess) {
        // HTTP 200 但业务失败
        data['runtimeType'] = 'failure';
      } else {
        // HTTP 非 200
        data['runtimeType'] = 'error';
      }

      return super.onResponse(response, handler);
    }

    // Map 但没有 code 字段，包装成标准 ApiResponse 格式
    if (data is Map<String, dynamic>) {
      response.data = {
        'code': 0,
        'message': 'success',
        'data': data,
        'runtimeType': 'success',
      };
      return super.onResponse(response, handler);
    }

    // 如果数据是 List，包装成标准 ApiResponse 格式
    if (data is List) {
      response.data = {
        'code': 0,
        'message': 'success',
        'data': data,
        'runtimeType': 'success',
      };
      return super.onResponse(response, handler);
    }

    super.onResponse(response, handler);
  }
}
