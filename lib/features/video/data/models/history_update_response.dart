import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_update_response.freezed.dart';
part 'history_update_response.g.dart';

@freezed
sealed class HistoryUpdateResponse with _$HistoryUpdateResponse {
  const factory HistoryUpdateResponse({@Default(false) bool finished}) =
      _HistoryUpdateResponse;

  factory HistoryUpdateResponse.fromJson(Map<String, dynamic> json) =>
      _$HistoryUpdateResponseFromJson(json);
}
