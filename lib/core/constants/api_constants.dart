import 'dart:io';
import 'package:flutter/foundation.dart';

/// API 相关常量
class ApiConstants {
  ApiConstants._();

  /// 本地开发环境 - 宿主机局域网 IP（MuMu 等桥接模式模拟器使用）
  static const String _devHost = 'localhost';

  /// 本地开发环境基础地址
  /// 自动根据运行平台分配本地测试 IP：
  /// - Android 模拟器（MuMu 桥接模式）通过宿主机局域网 IP 访问
  /// - iOS 模拟器/桌面端/Web 通过 localhost 访问
  static String get devBaseUrl {
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://$_devHost:8080';
    }
    return 'http://localhost:8080';
  }

  /// 生产环境基础地址
  static const String prodBaseUrl = 'https://api.microvibe.com';

  /// 当前使用的基础地址（建议使用方法以便动态获取环境）
  static String get baseUrl => devBaseUrl;

  /// API 版本前缀
  static const String apiPrefix = '/api/v1';

  /// 连接超时（毫秒）
  static const int connectTimeout = 10000;

  /// 接收超时（毫秒）
  static const int receiveTimeout = 30000;

  /// WebSocket 直播信令地址
  static String get wsUrl =>
      '${baseUrl.replaceFirst('http', 'ws')}$apiPrefix/live/ws';

  /// WebSocket 消息推送地址
  static String get messageWsUrl =>
      '${baseUrl.replaceFirst('http', 'ws')}$apiPrefix/messages/ws';

  /// 规范化 URL，在开发环境下支持将 localhost 替换为宿主机 IP（主要针对 Android 模拟器）
  /// 同时支持将相对路径（如 /uploads/...）补充为完整的 baseUrl 路径
  static String normalizeUrl(String? url) {
    if (url == null || url.isEmpty) return '';

    String normalized = url;

    // 处理相对路径，补充 baseUrl
    if (!normalized.startsWith('http')) {
      if (normalized.startsWith('/')) {
        normalized = '$baseUrl$normalized';
      } else {
        normalized = '$baseUrl/$normalized';
      }
    }

    // 在开发环境下，将 localhost 替换为宿主机 IP（针对 Android 模拟器）
    if (kDebugMode &&
        !kIsWeb &&
        Platform.isAndroid &&
        (normalized.contains('localhost') ||
            normalized.contains('127.0.0.1'))) {
      normalized = normalized
          .replaceFirst('localhost', _devHost)
          .replaceFirst('127.0.0.1', _devHost);
    }

    return normalized;
  }
}
