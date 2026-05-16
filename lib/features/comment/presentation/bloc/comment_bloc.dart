import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/comment/domain/entities/comment_entity.dart';
import 'package:microvibe/features/comment/domain/usecases/create_comment_usecase.dart';
import 'package:microvibe/features/comment/domain/usecases/get_comment_replies_usecase.dart';
import 'package:microvibe/features/comment/domain/usecases/get_video_comments_usecase.dart';
import 'package:microvibe/features/interaction/domain/usecases/like_comment_usecase.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:collection/collection.dart';

part 'comment_event.dart';
part 'comment_state.dart';
part 'comment_bloc.freezed.dart';

@injectable
class CommentBloc extends Bloc<CommentEvent, CommentState> {
  final GetVideoCommentsUseCase _getVideoCommentsUseCase;
  final CreateCommentUseCase _createCommentUseCase;
  final LikeCommentUseCase _likeCommentUseCase;
  final GetCommentRepliesUseCase _getCommentRepliesUseCase;
  final AuthBloc _authBloc;

  CommentBloc(
    this._getVideoCommentsUseCase,
    this._createCommentUseCase,
    this._likeCommentUseCase,
    this._getCommentRepliesUseCase,
    this._authBloc,
  ) : super(const CommentState()) {
    on<_FetchComments>(_onFetchComments);
    on<_PostComment>(_onPostComment);
    on<_LikeComment>(_onLikeComment);
    on<_FetchReplies>(_onFetchReplies);
  }

  Future<void> _onFetchComments(
    _FetchComments event,
    Emitter<CommentState> emit,
  ) async {
    if (event.isRefresh) {
      emit(
        state.copyWith(
          status: CommentBlocStatus.loading,
          currentPage: 1,
          comments: [],
        ),
      );
    } else {
      if (state.status == CommentBlocStatus.loading ||
          !state.hasMore && state.comments.isNotEmpty) {
        return;
      }
      emit(state.copyWith(status: CommentBlocStatus.loading));
    }

    final result = await _getVideoCommentsUseCase(
      GetVideoCommentsParams(videoId: event.videoId, page: state.currentPage),
    ).run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CommentBlocStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (pageData) => emit(
        state.copyWith(
          status: CommentBlocStatus.success,
          comments: [...state.comments, ...pageData.list],
          hasMore: pageData.hasMore,
          currentPage: state.currentPage + 1,
        ),
      ),
    );
  }

  Future<void> _onPostComment(
    _PostComment event,
    Emitter<CommentState> emit,
  ) async {
    final user = _authBloc.state.maybeWhen(
      authenticated: (u) => u,
      orElse: () => null,
    );

    final optimisticId = -DateTime.now().millisecondsSinceEpoch;
    final optimisticComment = CommentEntity(
      id: optimisticId,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      videoId: event.videoId,
      userId: user?.id ?? 0,
      content: event.content,
      parentId: event.parentId,
      likeCount: 0,
      replyCount: 0,
      status: CommentStatus.normal,
      userName: user?.nickname ?? user?.username,
      userAvatar: user?.avatar,
    );

    emit(
      state.copyWith(
        status: CommentBlocStatus.success,
        comments: [optimisticComment, ...state.comments],
      ),
    );

    final result = await _createCommentUseCase(
      CreateCommentParams(
        videoId: event.videoId,
        content: event.content,
        parentId: event.parentId,
        replyToUserId: event.replyToUserId,
      ),
    ).run();

    result.fold(
      (failure) {
        final rollback = state.comments
            .where((c) => c.id != optimisticId)
            .toList();
        emit(
          state.copyWith(
            status: CommentBlocStatus.failure,
            comments: rollback,
            errorMessage: failure.message,
          ),
        );
      },
      (realComment) {
        final updated = state.comments.map((c) {
          if (c.id == optimisticId) {
            return realComment.userName != null
                ? realComment
                : realComment.copyWith(
                    userName: user?.nickname ?? user?.username,
                    userAvatar: user?.avatar,
                  );
          }
          return c;
        }).toList();
        emit(
          state.copyWith(status: CommentBlocStatus.success, comments: updated),
        );
        getIt<VideoActionBus>().fire(
          CommentCountChangedSignal(videoId: event.videoId),
        );
      },
    );
  }

  Future<void> _onLikeComment(
    _LikeComment event,
    Emitter<CommentState> emit,
  ) async {
    final target = state.comments.firstWhereOrNull(
      (c) => c.id == event.commentId,
    );
    if (target == null) return;

    final isCurrentlyLiked = target.isLiked ?? false;
    final updatedComments = state.comments.map((c) {
      if (c.id == event.commentId) {
        return c.copyWith(
          isLiked: !isCurrentlyLiked,
          likeCount: isCurrentlyLiked ? c.likeCount - 1 : c.likeCount + 1,
        );
      }
      return c;
    }).toList();

    emit(state.copyWith(comments: updatedComments));

    await _likeCommentUseCase(
      LikeCommentParams(commentId: event.commentId, isLike: !isCurrentlyLiked),
    ).run();
  }

  Future<void> _onFetchReplies(
    _FetchReplies event,
    Emitter<CommentState> emit,
  ) async {
    final result = await _getCommentRepliesUseCase(
      GetCommentRepliesParams(
        commentId: event.commentId,
        page: event.page,
        pageSize: event.pageSize,
      ),
    ).run();

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (pageData) {
        final existingIds = state.comments.map((c) => c.id).toSet();
        final newReplies = pageData.list
            .where((c) => !existingIds.contains(c.id))
            .toList();
        emit(state.copyWith(comments: [...state.comments, ...newReplies]));
      },
    );
  }
}
