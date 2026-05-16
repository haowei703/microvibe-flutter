import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_suggestions_model.freezed.dart';
part 'search_suggestions_model.g.dart';

@freezed
sealed class SearchSuggestionsModel with _$SearchSuggestionsModel {
  const factory SearchSuggestionsModel({required List<dynamic> suggestions}) =
      _SearchSuggestionsModel;

  factory SearchSuggestionsModel.fromJson(Map<String, dynamic> json) =>
      _$SearchSuggestionsModelFromJson(json);
}

extension SearchSuggestionsModelX on SearchSuggestionsModel {
  List<String> toStringList() {
    return suggestions.map((e) => e.toString()).toList();
  }
}
