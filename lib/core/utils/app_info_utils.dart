import 'package:package_info_plus/package_info_plus.dart';

/// 应用信息工具类
/// 提供应用包名、版本号等信息
class AppInfoUtils {
  static PackageInfo? _packageInfo;

  /// 初始化应用信息
  static Future<void> initialize() async {
    _packageInfo = await PackageInfo.fromPlatform();
  }

  /// 获取应用包名
  static String get packageName {
    if (_packageInfo == null) {
      throw StateError(
        'AppInfoUtils not initialized. Call AppInfoUtils.initialize() in main()',
      );
    }
    return _packageInfo!.packageName;
  }

  /// 获取应用名称
  static String get appName {
    if (_packageInfo == null) {
      throw StateError(
        'AppInfoUtils not initialized. Call AppInfoUtils.initialize() in main()',
      );
    }
    return _packageInfo!.appName;
  }

  /// 获取应用版本号
  static String get version {
    if (_packageInfo == null) {
      throw StateError(
        'AppInfoUtils not initialized. Call AppInfoUtils.initialize() in main()',
      );
    }
    return _packageInfo!.version;
  }

  /// 获取构建号
  static String get buildNumber {
    if (_packageInfo == null) {
      throw StateError(
        'AppInfoUtils not initialized. Call AppInfoUtils.initialize() in main()',
      );
    }
    return _packageInfo!.buildNumber;
  }

  /// 获取完整版本信息
  static String get fullVersion {
    return '$version ($buildNumber)';
  }

  /// 获取 PackageInfo 实例
  static PackageInfo? get packageInfo => _packageInfo;

  /// 检查是否已初始化
  static bool get isInitialized => _packageInfo != null;
}
