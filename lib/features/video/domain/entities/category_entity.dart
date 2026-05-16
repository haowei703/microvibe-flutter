import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_entity.freezed.dart';

@freezed
sealed class CategoryEntity with _$CategoryEntity {
  const factory CategoryEntity({
    required int id,
    required String name,
    required String description,
    required String icon,
    required int sort, // 排序值
    required int status, // 状态（1-启用，0-禁用）
  }) = _CategoryEntity;
}
