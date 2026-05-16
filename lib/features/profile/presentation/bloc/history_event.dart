part of 'history_bloc.dart';

@freezed
class HistoryEvent with _$HistoryEvent {
  const factory HistoryEvent.loadVideoHistory({
    @Default(false) bool refresh,
    bool? finished,
  }) = _LoadVideoHistory;

  const factory HistoryEvent.loadVisitorHistory({
    @Default(false) bool refresh,
    @Default(true) bool visited,
  }) = _LoadVisitorHistory;

  const factory HistoryEvent.deleteVideoHistory(int id) = _DeleteVideoHistory;

  const factory HistoryEvent.clearVideoHistory() = _ClearVideoHistory;

  const factory HistoryEvent.tabChanged(int index) = _TabChanged;
}
