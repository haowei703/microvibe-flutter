part of 'home_bloc.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  // 切换顶部导航
  const factory HomeEvent.changeTab(int tabIndex) = _ChangeTab;
}
