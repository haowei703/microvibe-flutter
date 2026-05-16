import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// 统一的安全 Token 管理器，使用 flutter_secure_storage，自动适配各平台安全策略
@lazySingleton
class SecureTokenManager {
  final FlutterSecureStorage _storage;

  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';

  SecureTokenManager()
    : _storage = const FlutterSecureStorage(
        // Android 平台：强制使用 EncryptedSharedPreferences，更安全
        aOptions: AndroidOptions(),
        // iOS 平台：在设备解锁后可访问 Keychain
        iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
        // Web平台默认行为
        webOptions: WebOptions(
          dbName: 'microvibe_secure_storage',
          publicKey: 'microvibe_public_key',
        ),
        // macOS平台
        mOptions: MacOsOptions(
          accessibility: KeychainAccessibility.first_unlock,
        ),
        // windows平台
        wOptions: WindowsOptions(),
        // linux平台
        lOptions: LinuxOptions(),
      );

  /// 保存核心 Token
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// 获取核心 Token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// 删除核心 Token
  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  /// 保存用户信息 JSON
  Future<void> saveUserJson(String json) async {
    await _storage.write(key: _userKey, value: json);
  }

  /// 获取用户信息 JSON
  Future<String?> getUserJson() async {
    return await _storage.read(key: _userKey);
  }

  /// 删除用户信息 JSON
  Future<void> deleteUserJson() async {
    await _storage.delete(key: _userKey);
  }
}
