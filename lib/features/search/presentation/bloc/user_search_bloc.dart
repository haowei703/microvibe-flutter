import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/search/domain/usecases/search_params.dart';
import 'package:microvibe/features/search/domain/usecases/search_users_usecase.dart';

part 'user_search_event.dart';
part 'user_search_state.dart';
part 'user_search_bloc.freezed.dart';

@injectable
class UserSearchBloc extends Bloc<UserSearchEvent, UserSearchState> {
  final SearchUsersUseCase _searchUsersUseCase;

  static const int _pageSize = 20;
  String _currentKeyword = '';

  UserSearchBloc(this._searchUsersUseCase) : super(const UserSearchState()) {
    on<UserSearchEvent>((event, emit) async {
      await event.map(
        search: (e) async {
          _currentKeyword = e.keyword;
          emit(
            state.copyWith(
              users: [],
              isLoading: true,
              errorMessage: null,
              currentPage: 1,
              hasReachedMax: false,
            ),
          );
          await _fetchPage(1, emit);
        },
        loadNextPage: (e) async {
          if (state.hasReachedMax || state.isLoading) return;
          emit(state.copyWith(isLoading: true));
          await _fetchPage(state.currentPage + 1, emit);
        },
      );
    });
  }

  Future<void> _fetchPage(int page, Emitter<UserSearchState> emit) async {
    final result = await _searchUsersUseCase(
      SearchPageParams(
        keyword: _currentKeyword,
        page: page,
        pageSize: _pageSize,
      ),
    ).run();

    result.fold(
      (failure) {
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      },
      (pageData) {
        final isLastPage = !pageData.hasMore;
        final newItems = pageData.list;

        emit(
          state.copyWith(
            isLoading: false,
            users: page == 1 ? newItems : [...state.users, ...newItems],
            hasReachedMax: isLastPage,
            currentPage: page,
          ),
        );
      },
    );
  }
}
