import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/visitor_entity.dart';
import 'package:microvibe/features/auth/domain/usecases/get_visited.dart';
import 'package:microvibe/features/auth/domain/usecases/get_visitors.dart';
import 'package:microvibe/features/video/domain/entities/video_history_entity.dart';
import 'package:microvibe/features/video/domain/usecases/clear_video_history.dart';
import 'package:microvibe/features/video/domain/usecases/delete_video_history.dart';
import 'package:microvibe/features/video/domain/usecases/get_watch_history.dart';

part 'history_event.dart';
part 'history_state.dart';
part 'history_bloc.freezed.dart';

@injectable
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final GetWatchHistory _getWatchHistory;
  final DeleteVideoHistory _deleteVideoHistory;
  final ClearVideoHistory _clearVideoHistory;
  final GetVisitors _getVisitors;
  final GetVisited _getVisited;

  HistoryBloc({
    required GetWatchHistory getWatchHistory,
    required DeleteVideoHistory deleteVideoHistory,
    required ClearVideoHistory clearVideoHistory,
    required GetVisitors getVisitors,
    required GetVisited getVisited,
  }) : _getWatchHistory = getWatchHistory,
       _deleteVideoHistory = deleteVideoHistory,
       _clearVideoHistory = clearVideoHistory,
       _getVisitors = getVisitors,
       _getVisited = getVisited,
       super(HistoryState.initial()) {
    on<_LoadVideoHistory>(_onLoadVideoHistory);
    on<_LoadVisitorHistory>(_onLoadVisitorHistory);
    on<_DeleteVideoHistory>(_onDeleteVideoHistory);
    on<_ClearVideoHistory>(_onClearVideoHistory);
    on<_TabChanged>(_onTabChanged);
  }

  Future<void> _onLoadVideoHistory(
    _LoadVideoHistory event,
    Emitter<HistoryState> emit,
  ) async {
    final PagingState<int, VideoHistoryEntity> currentTabState =
        _getVideoTabState(event.finished);

    // 如果不是强制刷新，且筛选器发生变化，且当前筛选器已有数据，则只更新标识并返回
    if (!event.refresh &&
        event.finished != state.videoFilterFinished &&
        currentTabState.items != null &&
        currentTabState.items!.isNotEmpty) {
      emit(state.copyWith(videoFilterFinished: event.finished));
      return;
    }

    final bool isRefresh =
        event.refresh || event.finished != state.videoFilterFinished;

    // 计算当前页码
    final int currentPageKey = isRefresh
        ? 1
        : (currentTabState.keys == null || currentTabState.keys!.isEmpty
              ? 1
              : currentTabState.keys!.last);

    if (isRefresh) {
      _updateVideoState(
        emit,
        event.finished,
        PagingState<int, VideoHistoryEntity>(
          pages: [],
          keys: [],
          hasNextPage: true,
          isLoading: true,
        ),
        updateFilter: true,
      );
    } else {
      if (!currentTabState.hasNextPage || currentTabState.isLoading) return;
      _updateVideoState(
        emit,
        event.finished,
        currentTabState.copyWith(isLoading: true, error: null),
      );
    }

    // 获取最新的分页状态
    final PagingState<int, VideoHistoryEntity> tabToFetch = _getVideoTabState(
      event.finished,
    );

    final result = await _getWatchHistory(
      GetWatchHistoryParams(
        page: currentPageKey,
        pageSize: 20,
        finished: event.finished,
      ),
    ).run();

    result.fold(
      (failure) {
        _updateVideoState(
          emit,
          event.finished,
          tabToFetch.copyWith(isLoading: false, error: failure.message),
        );
        emit(state.copyWith(errorMessage: failure.message));
      },
      (pageData) {
        final List<VideoHistoryEntity> newItems = pageData.list;
        final bool hasMore = pageData.list.length >= 20;
        final int nextKey = currentPageKey + 1;

        _updateVideoState(
          emit,
          event.finished,
          PagingState<int, VideoHistoryEntity>(
            isLoading: false,
            pages: isRefresh ? [newItems] : [...?tabToFetch.pages, newItems],
            keys: isRefresh ? [nextKey] : [...?tabToFetch.keys, nextKey],
            hasNextPage: hasMore,
          ),
        );
      },
    );
  }

  PagingState<int, VideoHistoryEntity> _getVideoTabState(bool? finished) {
    if (finished == null) return state.allVideos;
    if (finished) return state.finishedVideos;
    return state.unfinishedVideos;
  }

  void _updateVideoState(
    Emitter<HistoryState> emit,
    bool? finished,
    PagingState<int, VideoHistoryEntity> tabState, {
    bool updateFilter = false,
  }) {
    if (finished == null) {
      emit(
        state.copyWith(
          allVideos: tabState,
          videoFilterFinished: updateFilter ? null : state.videoFilterFinished,
        ),
      );
    } else if (finished) {
      emit(
        state.copyWith(
          finishedVideos: tabState,
          videoFilterFinished: updateFilter ? true : state.videoFilterFinished,
        ),
      );
    } else {
      emit(
        state.copyWith(
          unfinishedVideos: tabState,
          videoFilterFinished: updateFilter ? false : state.videoFilterFinished,
        ),
      );
    }
  }

  Future<void> _onLoadVisitorHistory(
    _LoadVisitorHistory event,
    Emitter<HistoryState> emit,
  ) async {
    final PagingState<int, VisitorEntity> currentTabState = _getVisitorTabState(
      event.visited,
    );

    // 缓存逻辑
    if (!event.refresh &&
        event.visited != state.isShowingVisited &&
        currentTabState.items != null &&
        currentTabState.items!.isNotEmpty) {
      emit(state.copyWith(isShowingVisited: event.visited));
      return;
    }

    final bool isRefresh =
        event.refresh || event.visited != state.isShowingVisited;

    final int currentPageKey = isRefresh
        ? 1
        : (currentTabState.keys == null || currentTabState.keys!.isEmpty
              ? 1
              : currentTabState.keys!.last);

    if (isRefresh) {
      _updateVisitorState(
        emit,
        event.visited,
        PagingState<int, VisitorEntity>(
          pages: [],
          keys: [],
          hasNextPage: true,
          isLoading: true,
        ),
        updateFilter: true,
      );
    } else {
      if (!currentTabState.hasNextPage || currentTabState.isLoading) return;
      _updateVisitorState(
        emit,
        event.visited,
        currentTabState.copyWith(isLoading: true, error: null),
      );
    }

    final PagingState<int, VisitorEntity> tabToFetch = _getVisitorTabState(
      event.visited,
    );

    final result = event.visited
        ? await _getVisited(
            GetVisitedParams(page: currentPageKey, pageSize: 20),
          ).run()
        : await _getVisitors(
            GetVisitorsParams(page: currentPageKey, pageSize: 20),
          ).run();

    result.fold(
      (failure) {
        _updateVisitorState(
          emit,
          event.visited,
          tabToFetch.copyWith(isLoading: false, error: failure.message),
        );
        emit(state.copyWith(errorMessage: failure.message));
      },
      (pageData) {
        final List<VisitorEntity> newItems = pageData.list;
        final bool hasMore = pageData.list.length >= 20;
        final int nextKey = currentPageKey + 1;

        _updateVisitorState(
          emit,
          event.visited,
          PagingState<int, VisitorEntity>(
            isLoading: false,
            pages: isRefresh ? [newItems] : [...?tabToFetch.pages, newItems],
            keys: isRefresh ? [nextKey] : [...?tabToFetch.keys, nextKey],
            hasNextPage: hasMore,
          ),
        );
      },
    );
  }

  PagingState<int, VisitorEntity> _getVisitorTabState(bool visited) {
    return visited ? state.visitedHistory : state.visitorsHistory;
  }

  void _updateVisitorState(
    Emitter<HistoryState> emit,
    bool visited,
    PagingState<int, VisitorEntity> tabState, {
    bool updateFilter = false,
  }) {
    if (visited) {
      emit(
        state.copyWith(
          visitedHistory: tabState,
          isShowingVisited: updateFilter ? true : state.isShowingVisited,
        ),
      );
    } else {
      emit(
        state.copyWith(
          visitorsHistory: tabState,
          isShowingVisited: updateFilter ? false : state.isShowingVisited,
        ),
      );
    }
  }

  Future<void> _onDeleteVideoHistory(
    _DeleteVideoHistory event,
    Emitter<HistoryState> emit,
  ) async {
    final result = await _deleteVideoHistory(
      DeleteVideoHistoryParams(id: event.id),
    ).run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) {
        // 重置所有缓存列表中的该项
        emit(
          state.copyWith(
            allVideos: state.allVideos.copyWith(
              pages: state.allVideos.pages
                  ?.map((page) => page.where((h) => h.id != event.id).toList())
                  .toList(),
            ),
            unfinishedVideos: state.unfinishedVideos.copyWith(
              pages: state.unfinishedVideos.pages
                  ?.map((page) => page.where((h) => h.id != event.id).toList())
                  .toList(),
            ),
            finishedVideos: state.finishedVideos.copyWith(
              pages: state.finishedVideos.pages
                  ?.map((page) => page.where((h) => h.id != event.id).toList())
                  .toList(),
            ),
          ),
        );
      },
    );
  }

  Future<void> _onClearVideoHistory(
    _ClearVideoHistory event,
    Emitter<HistoryState> emit,
  ) async {
    final result = await _clearVideoHistory(NoParams()).run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) => emit(
        state.copyWith(
          allVideos: PagingState<int, VideoHistoryEntity>(
            pages: [],
            keys: [],
            hasNextPage: false,
            isLoading: false,
          ),
          unfinishedVideos: PagingState<int, VideoHistoryEntity>(
            pages: [],
            keys: [],
            hasNextPage: false,
            isLoading: false,
          ),
          finishedVideos: PagingState<int, VideoHistoryEntity>(
            pages: [],
            keys: [],
            hasNextPage: false,
            isLoading: false,
          ),
        ),
      ),
    );
  }

  void _onTabChanged(_TabChanged event, Emitter<HistoryState> emit) {
    emit(state.copyWith(currentTabIndex: event.index));
  }
}
