part of 'history_bloc.dart';

enum HistoryStatus { initial, loading, success, failure }

@freezed
sealed class HistoryState with _$HistoryState {
  const factory HistoryState({
    // 视频历史 - 不同筛选状态的分页缓存
    required PagingState<int, VideoHistoryEntity> allVideos,
    required PagingState<int, VideoHistoryEntity> unfinishedVideos,
    required PagingState<int, VideoHistoryEntity> finishedVideos,
    bool? videoFilterFinished, // null: all, true: finished, false: unfinished
    // 访客历史 - 不同类型的分页缓存
    required PagingState<int, VisitorEntity> visitedHistory,
    required PagingState<int, VisitorEntity> visitorsHistory,
    @Default(true) bool isShowingVisited, // true: 我看过谁, false: 谁看过我

    @Default(0) int currentTabIndex,
    String? errorMessage,
  }) = _HistoryState;

  factory HistoryState.initial() => HistoryState(
    allVideos: PagingState<int, VideoHistoryEntity>(
      pages: [],
      keys: [],
      hasNextPage: true,
      isLoading: false,
    ),
    unfinishedVideos: PagingState<int, VideoHistoryEntity>(
      pages: [],
      keys: [],
      hasNextPage: true,
      isLoading: false,
    ),
    finishedVideos: PagingState<int, VideoHistoryEntity>(
      pages: [],
      keys: [],
      hasNextPage: true,
      isLoading: false,
    ),
    visitedHistory: PagingState<int, VisitorEntity>(
      pages: [],
      keys: [],
      hasNextPage: true,
      isLoading: false,
    ),
    visitorsHistory: PagingState<int, VisitorEntity>(
      pages: [],
      keys: [],
      hasNextPage: true,
      isLoading: false,
    ),
  );
}
