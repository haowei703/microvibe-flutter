import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_history_entity.freezed.dart';

@freezed
sealed class SearchHistoryEntity with _$SearchHistoryEntity {
  const factory SearchHistoryEntity({
    required int id,
    required int userId,
    required String keyword,
    required String category,
    required DateTime createdAt,
  }) = _SearchHistoryEntity;
}
