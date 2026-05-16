part of 'home_bloc.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState({
    @Default(2) int currentTabIndex, // 默认推荐标签
  }) = _HomeState;
}
