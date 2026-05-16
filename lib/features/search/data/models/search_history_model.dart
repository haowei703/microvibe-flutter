import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/search/domain/entities/search_history_entity.dart';

part 'search_history_model.freezed.dart';
part 'search_history_model.g.dart';

@freezed
sealed class SearchHistoryModel with _$SearchHistoryModel {
  const SearchHistoryModel._();

  const factory SearchHistoryModel({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    required String keyword,
    required String category,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SearchHistoryModel;

  factory SearchHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$SearchHistoryModelFromJson(json);

  SearchHistoryEntity toEntity() {
    return SearchHistoryEntity(
      id: id,
      userId: userId,
      keyword: keyword,
      category: category,
      createdAt: createdAt,
    );
  }
}
