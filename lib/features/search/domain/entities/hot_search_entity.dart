import 'package:freezed_annotation/freezed_annotation.dart';

part 'hot_search_entity.freezed.dart';

@freezed
sealed class HotSearchEntity with _$HotSearchEntity {
  const factory HotSearchEntity({
    required int id,
    required String keyword,
    required int searchCount,
  }) = _HotSearchEntity;
}
