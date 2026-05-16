import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

/// 本地存储工具类 (使用 Hive 替代 SharedPreferences)
@lazySingleton
class StorageUtils {
  final Box<dynamic> _box;

  StorageUtils(@Named('storageBox') this._box);

  // 字符串操作
  Future<bool> setString(String key, String value) async {
    try {
      await _box.put(key, value);
      return true;
    } catch (e) {
      return false;
    }
  }

  String? getString(String key) {
    final value = _box.get(key);
    return value is String ? value : null;
  }

  // 布尔操作
  Future<bool> setBool(String key, bool value) async {
    try {
      await _box.put(key, value);
      return true;
    } catch (e) {
      return false;
    }
  }

  bool? getBool(String key) {
    final value = _box.get(key);
    return value is bool ? value : null;
  }

  // 整数操作
  Future<bool> setInt(String key, int value) async {
    try {
      await _box.put(key, value);
      return true;
    } catch (e) {
      return false;
    }
  }

  int? getInt(String key) {
    final value = _box.get(key);
    return value is int ? value : null;
  }

  // 删除
  Future<bool> remove(String key) async {
    try {
      await _box.delete(key);
      return true;
    } catch (e) {
      return false;
    }
  }

  // 清空所有
  Future<bool> clear() async {
    try {
      await _box.clear();
      return true;
    } catch (e) {
      return false;
    }
  }
}
