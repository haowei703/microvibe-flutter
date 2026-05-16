import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';
import 'package:microvibe/features/social/domain/usecases/follow_user_usecase.dart';
import 'package:microvibe/features/social/domain/usecases/get_followers_usecase.dart';
import 'package:microvibe/features/social/domain/usecases/get_following_usecase.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:injectable/injectable.dart';

part 'follow_list_event.dart';
part 'follow_list_state.dart';
part 'follow_list_bloc.freezed.dart';

enum FollowListType { following, followers }

abstract class FollowListBloc extends Bloc<FollowListEvent, FollowListState> {
  final GetFollowingUseCase getFollowingUseCase;
  final GetFollowersUseCase getFollowersUseCase;
  final FollowUserUseCase followUserUseCase;
  final VideoActionBus videoActionBus;
  StreamSubscription<VideoActionSignal>? _followSub;

  FollowListBloc({
    required this.getFollowingUseCase,
    required this.getFollowersUseCase,
    required this.followUserUseCase,
    required this.videoActionBus,
  }) : super(FollowListState.initial()) {
    on<_LoadList>(_onLoadList);
    on<_ToggleFollow>(_onToggleFollow);
    on<_ExternalFollowChanged>(_onExternalFollowChanged);

    _followSub = videoActionBus.signals.listen((signal) {
      if (signal is FollowSignal) {
        add(
          FollowListEvent.externalFollowChanged(
            userId: signal.userId,
            isFollowed: signal.isFollowing,
          ),
        );
      }
    });
  }

  @override
  Future<void> close() {
    _followSub?.cancel();
    return super.close();
  }

  Future<void> _onLoadList(
    _LoadList event,
    Emitter<FollowListState> emit,
  ) async {
    final isRefresh = event.page == 1;

    if (!isRefresh &&
        (state.pagingState.isLoading || !state.pagingState.hasNextPage)) {
      return;
    }

    if (isRefresh) {
      emit(
        state.copyWith(
          pagingState: PagingState<int, UserFollowEntity>(
            pages: [],
            keys: [],
            hasNextPage: true,
            isLoading: true,
          ),
        ),
      );
    } else {
      emit(
        state.copyWith(
          pagingState: state.pagingState.copyWith(isLoading: true, error: null),
        ),
      );
    }

    final result =
        await (event.type == FollowListType.following
                ? getFollowingUseCase(
                    GetFollowListParams(
                      userId: event.userId,
                      page: event.page,
                      pageSize: 20,
                    ),
                  )
                : getFollowersUseCase(
                    GetFollowListParams(
                      userId: event.userId,
                      page: event.page,
                      pageSize: 20,
                    ),
                  ))
            .run();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            pagingState: state.pagingState.copyWith(
              error: failure.message,
              isLoading: false,
            ),
          ),
        );
      },
      (pageData) {
        final hasMore = pageData.list.length >= 20;
        final nextKey = event.page + 1;

        emit(
          state.copyWith(
            pagingState: state.pagingState.copyWith(
              pages: isRefresh
                  ? [pageData.list]
                  : [...?state.pagingState.pages, pageData.list],
              keys: isRefresh
                  ? [nextKey]
                  : [...?state.pagingState.keys, nextKey],
              hasNextPage: hasMore,
              isLoading: false,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onToggleFollow(
    _ToggleFollow event,
    Emitter<FollowListState> emit,
  ) async {
    // 乐观更新UI
    final updatedPages = state.pagingState.pages?.map((page) {
      return page.map((user) {
        if (user.id == event.userId) {
          return user.copyWith(isFollowed: event.isFollow);
        }
        return user;
      }).toList();
    }).toList();

    emit(
      state.copyWith(
        pagingState: state.pagingState.copyWith(pages: updatedPages),
      ),
    );

    // 调用API
    final result = await followUserUseCase(
      FollowUserParams(userId: event.userId, isFollow: event.isFollow),
    ).run();

    result.fold(
      (failure) {
        // 失败时回滚
        final revertedPages = state.pagingState.pages?.map((page) {
          return page.map((user) {
            if (user.id == event.userId) {
              return user.copyWith(isFollowed: !event.isFollow);
            }
            return user;
          }).toList();
        }).toList();

        emit(
          state.copyWith(
            pagingState: state.pagingState.copyWith(pages: revertedPages),
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        videoActionBus.fire(
          FollowSignal(userId: event.userId, isFollowing: event.isFollow),
        );
      },
    );
  }

  Future<void> _onExternalFollowChanged(
    _ExternalFollowChanged event,
    Emitter<FollowListState> emit,
  ) async {
    final updatedPages = state.pagingState.pages?.map((page) {
      return page.map((user) {
        if (user.id == event.userId) {
          return user.copyWith(isFollowed: event.isFollowed);
        }
        return user;
      }).toList();
    }).toList();

    if (updatedPages != null) {
      emit(
        state.copyWith(
          pagingState: state.pagingState.copyWith(pages: updatedPages),
        ),
      );
    }
  }
}

/// 关注列表专用 BLoC
@injectable
class FollowingListBloc extends FollowListBloc {
  FollowingListBloc({
    required super.getFollowingUseCase,
    required super.getFollowersUseCase,
    required super.followUserUseCase,
    required super.videoActionBus,
  });
}

/// 粉丝列表专用 BLoC
@injectable
class FollowersListBloc extends FollowListBloc {
  FollowersListBloc({
    required super.getFollowingUseCase,
    required super.getFollowersUseCase,
    required super.followUserUseCase,
    required super.videoActionBus,
  });
}
