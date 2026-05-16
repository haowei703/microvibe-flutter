import 'dart:convert';
import 'package:flutter/services.dart';

class AssetsLoaderUtils {
  /// Load generic List of T from json file
  /// [path] is the asset path
  /// [fromJson] is the factory method to convert json to T
  static Future<List<T>> loadList<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final jsonString = await rootBundle.loadString(path);
      final jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList.map((e) => fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception('Failed to load assets: $path, error: $e');
    }
  }

  /// Load generic T from json file
  static Future<T> load<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final jsonString = await rootBundle.loadString(path);
      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      return fromJson(jsonMap);
    } catch (e) {
      throw Exception('Failed to load assets: $path, error: $e');
    }
  }
}
