import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/domain/entities/hashtag_entity.dart';
import 'package:microvibe/features/search/domain/entities/hot_search_entity.dart';
import 'package:microvibe/features/search/domain/entities/search_history_entity.dart';
import 'package:microvibe/features/search/domain/entities/search_response_entity.dart';
import 'package:microvibe/features/search/domain/usecases/clear_search_history_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/get_hot_searches_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/get_search_history_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/get_search_suggestions_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/search_all_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/search_hashtags_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/search_params.dart';
import 'package:microvibe/features/search/domain/usecases/search_users_usecase.dart';
import 'package:microvibe/features/search/domain/usecases/search_videos_usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';

part 'search_event.dart';
part 'search_state.dart';
part 'search_bloc.freezed.dart';

@injectable
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GetHotSearchesUseCase _getHotSearchesUseCase;
  final GetSearchHistoryUseCase _getSearchHistoryUseCase;
  final ClearSearchHistoryUseCase _clearSearchHistoryUseCase;
  final GetSearchSuggestionsUseCase _getSearchSuggestionsUseCase;
  final SearchAllUseCase _searchAllUseCase;
  final SearchVideosUseCase _searchVideosUseCase;
  final SearchUsersUseCase _searchUsersUseCase;
  final SearchHashtagsUseCase _searchHashtagsUseCase;

  static const int _pageSize = 20;

  SearchBloc(
    this._getHotSearchesUseCase,
    this._getSearchHistoryUseCase,
    this._clearSearchHistoryUseCase,
    this._getSearchSuggestionsUseCase,
    this._searchAllUseCase,
    this._searchVideosUseCase,
    this._searchUsersUseCase,
    this._searchHashtagsUseCase,
  ) : super(const SearchState()) {
    on<SearchEvent>((event, emit) async {
      await event.map(
        loadInitialData: (_) async => _onLoadInitialData(emit),
        clearHistory: (_) async => _onClearHistory(emit),
        getSuggestions: (e) async => _onGetSuggestions(e.keyword, emit),
        searchAll: (e) async => _onSearchAll(e.keyword, e.type, e.page, emit),
        searchVideos: (e) async => _onSearchVideos(e.keyword, e.page, emit),
        searchUsers: (e) async => _onSearchUsers(e.keyword, e.page, emit),
        searchHashtags: (e) async => _onSearchHashtags(e.keyword, e.page, emit),
      );
    });
  }

  Future<void> _onLoadInitialData(Emitter<SearchState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final hotSearchRes = await _getHotSearchesUseCase(NoParams()).run();
    final historyRes = await _getSearchHistoryUseCase(NoParams()).run();

    emit(
      state.copyWith(
        isLoading: false,
        hotSearches: hotSearchRes.fold((l) => [], (r) => r),
        searchHistory: historyRes.fold((l) => [], (r) => r),
        errorMessage: hotSearchRes.isLeft() && historyRes.isLeft()
            ? 'Failed to load initial data'
            : null,
      ),
    );
  }

  Future<void> _onClearHistory(Emitter<SearchState> emit) async {
    final result = await _clearSearchHistoryUseCase(NoParams()).run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) => emit(state.copyWith(searchHistory: [])),
    );
  }

  Future<void> _onGetSuggestions(
    String keyword,
    Emitter<SearchState> emit,
  ) async {
    if (keyword.isEmpty) {
      emit(state.copyWith(suggestions: []));
      return;
    }

    emit(state.copyWith(isSuggestionsLoading: true, errorMessage: null));
    final result = await _getSearchSuggestionsUseCase(keyword).run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isSuggestionsLoading: false,
          errorMessage: failure.message,
        ),
      ),
      (suggestions) => emit(
        state.copyWith(isSuggestionsLoading: false, suggestions: suggestions),
      ),
    );
  }

  Future<void> _onSearchAll(
    String keyword,
    String type,
    int page,
    Emitter<SearchState> emit,
  ) async {
    if (page == 1) {
      emit(
        state.copyWith(
          isLoading: true,
          errorMessage: null,
          searchResponse: null,
        ),
      );
    }

    final result = await _searchAllUseCase(
      SearchAllParams(
        keyword: keyword,
        type: type,
        page: page,
        pageSize: _pageSize,
      ),
    ).run();

    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (response) =>
          emit(state.copyWith(isLoading: false, searchResponse: response)),
    );
  }

  Future<void> _onSearchVideos(
    String keyword,
    int page,
    Emitter<SearchState> emit,
  ) async {
    if (page == 1) {
      emit(
        state.copyWith(
          isLoading: true,
          errorMessage: null,
          videos: [],
          hasReachedMaxVideos: false,
        ),
      );
    }

    final result = await _searchVideosUseCase(
      SearchPageParams(keyword: keyword, page: page, pageSize: _pageSize),
    ).run();

    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (pageData) {
        emit(
          state.copyWith(
            isLoading: false,
            videos: page == 1
                ? pageData.list
                : [...state.videos, ...pageData.list],
            hasReachedMaxVideos: !pageData.hasMore,
          ),
        );
      },
    );
  }

  Future<void> _onSearchUsers(
    String keyword,
    int page,
    Emitter<SearchState> emit,
  ) async {
    if (page == 1) {
      emit(
        state.copyWith(
          isLoading: true,
          errorMessage: null,
          users: [],
          hasReachedMaxUsers: false,
        ),
      );
    }

    final result = await _searchUsersUseCase(
      SearchPageParams(keyword: keyword, page: page, pageSize: _pageSize),
    ).run();

    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (pageData) {
        emit(
          state.copyWith(
            isLoading: false,
            users: page == 1
                ? pageData.list
                : [...state.users, ...pageData.list],
            hasReachedMaxUsers: !pageData.hasMore,
          ),
        );
      },
    );
  }

  Future<void> _onSearchHashtags(
    String keyword,
    int page,
    Emitter<SearchState> emit,
  ) async {
    if (page == 1) {
      emit(
        state.copyWith(
          isLoading: true,
          errorMessage: null,
          hashtags: [],
          hasReachedMaxHashtags: false,
        ),
      );
    }

    final result = await _searchHashtagsUseCase(
      SearchPageParams(keyword: keyword, page: page, pageSize: _pageSize),
    ).run();

    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (pageData) {
        emit(
          state.copyWith(
            isLoading: false,
            hashtags: page == 1
                ? pageData.list
                : [...state.hashtags, ...pageData.list],
            hasReachedMaxHashtags: !pageData.hasMore,
          ),
        );
      },
    );
  }
}
