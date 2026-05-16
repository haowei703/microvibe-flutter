import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/search/domain/entities/hot_search_entity.dart';

part 'hot_search_model.freezed.dart';
part 'hot_search_model.g.dart';

@freezed
sealed class HotSearchModel with _$HotSearchModel {
  const HotSearchModel._();

  const factory HotSearchModel({
    required int id,
    required String keyword,
    @Default(0) @JsonKey(name: 'search_count') int searchCount,
  }) = _HotSearchModel;

  factory HotSearchModel.fromJson(Map<String, dynamic> json) =>
      _$HotSearchModelFromJson(json);

  HotSearchEntity toEntity() {
    return HotSearchEntity(id: id, keyword: keyword, searchCount: searchCount);
  }
}
