import 'dart:typed_data';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/usecases/usecase.dart';
import 'package:microvibe/features/video/domain/entities/video_upload_draft_entity.dart';
import 'package:microvibe/features/video/domain/entities/category_entity.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/domain/usecases/get_categories_usecase.dart';
import 'package:microvibe/features/video/domain/usecases/upload_video_usecase.dart';
import 'package:microvibe/features/video/domain/usecases/save_video_draft_usecase.dart';
import 'package:microvibe/features/video/domain/usecases/get_video_draft_usecase.dart';
import 'package:microvibe/features/video/domain/usecases/clear_video_draft_usecase.dart';

part 'upload_video_event.dart';
part 'upload_video_state.dart';
part 'upload_video_bloc.freezed.dart';

@injectable
class UploadVideoBloc extends Bloc<UploadVideoEvent, UploadVideoState> {
  final UploadVideoUseCase _uploadVideoUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;
  final SaveVideoDraftUseCase _saveVideoDraftUseCase;
  final GetVideoDraftUseCase _getVideoDraftUseCase;
  final ClearVideoDraftUseCase _clearVideoDraftUseCase;

  UploadVideoBloc(
    this._uploadVideoUseCase,
    this._getCategoriesUseCase,
    this._saveVideoDraftUseCase,
    this._getVideoDraftUseCase,
    this._clearVideoDraftUseCase,
  ) : super(const UploadVideoState.initial()) {
    on<_UploadRequested>(_onUploadRequested);
    on<_CategoriesRequested>(_onCategoriesRequested);
    on<_DraftSaved>(_onDraftSaved);
    on<_DraftRequested>(_onDraftRequested);
    on<_DraftCleared>(_onDraftCleared);

    // 自动加载分类和草稿
    add(const UploadVideoEvent.categoriesRequested());
    add(const UploadVideoEvent.draftRequested());
  }

  Future<void> _onCategoriesRequested(
    _CategoriesRequested event,
    Emitter<UploadVideoState> emit,
  ) async {
    emit(
      state.maybeMap(
        initial: (s) => s.copyWith(isCategoriesLoading: true),
        orElse: () => state, // 其他状态下理论上不需要重新加载，但如果需要可以处理
      ),
    );

    final result = await _getCategoriesUseCase(NoParams()).run();

    result.fold(
      (failure) => emit(
        state.maybeMap(
          initial: (s) => s.copyWith(isCategoriesLoading: false),
          orElse: () => state,
        ),
      ),
      (categories) => emit(
        state.maybeMap(
          initial: (s) =>
              s.copyWith(categories: categories, isCategoriesLoading: false),
          orElse: () => state,
        ),
      ),
    );
  }

  Future<void> _onUploadRequested(
    _UploadRequested event,
    Emitter<UploadVideoState> emit,
  ) async {
    final categories = state.categories;
    emit(UploadVideoState.uploading(categories: categories));

    final result = await _uploadVideoUseCase(
      UploadVideoParams(
        filePath: event.filePath,
        fileBytes: event.fileBytes,
        fileName: event.fileName,
        coverPath: event.coverPath,
        coverBytes: event.coverBytes,
        coverName: event.coverName,
        title: event.title,
        description: event.description,
        categoryId: event.categoryId,
        tags: event.tags,
        isPublic: event.isPublic,
        allowComment: event.allowComment,
      ),
    ).run();

    result.fold(
      (failure) => emit(
        UploadVideoState.failure(
          message: failure.message,
          categories: categories,
          draft: state.draft,
        ),
      ),
      (video) {
        // 上传成功，清除草稿
        add(const UploadVideoEvent.draftCleared());
        emit(UploadVideoState.success(video: video, categories: categories));
      },
    );
  }

  Future<void> _onDraftSaved(
    _DraftSaved event,
    Emitter<UploadVideoState> emit,
  ) async {
    final result = await _saveVideoDraftUseCase(event.draft).run();
    result.fold(
      (failure) => null, // 忽略错误或记录日志
      (_) => emit(state.copyWith(draft: event.draft)),
    );
  }

  Future<void> _onDraftRequested(
    _DraftRequested event,
    Emitter<UploadVideoState> emit,
  ) async {
    final result = await _getVideoDraftUseCase(NoParams()).run();
    result.fold(
      (failure) => null,
      (draft) => emit(state.copyWith(draft: draft)),
    );
  }

  Future<void> _onDraftCleared(
    _DraftCleared event,
    Emitter<UploadVideoState> emit,
  ) async {
    final result = await _clearVideoDraftUseCase(NoParams()).run();
    result.fold((failure) => null, (_) => emit(state.copyWith(draft: null)));
  }
}
