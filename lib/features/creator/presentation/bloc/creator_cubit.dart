import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/creator/data/datasources/creator_remote_data_source.dart';
import 'package:microvibe/features/video/data/datasources/video_remote_datasource.dart';
import 'package:microvibe/features/comment/data/datasources/comment_remote_datasource.dart';
import 'package:microvibe/features/creator/data/models/creator_stats.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/comment/data/models/comment_model.dart';
import 'package:microvibe/features/video/data/models/category_model.dart';
import 'package:dio/dio.dart';

part 'creator_state.dart';
part 'creator_cubit.freezed.dart';

enum CreatorSection { dashboard, content, comment, tools }

class CreatorCubit extends Cubit<CreatorState> {
  final CreatorRemoteDataSource _creatorRemoteDataSource;
  final VideoRemoteDataSource _videoRemoteDataSource;
  final CommentRemoteDataSource _commentRemoteDataSource;

  CreatorCubit(
    this._creatorRemoteDataSource,
    this._videoRemoteDataSource,
    this._commentRemoteDataSource,
  ) : super(const CreatorState()) {
    init();
  }

  Future<void> init() async {
    await refreshAll();
  }

  Future<void> refreshAll() async {
    emit(state.copyWith(isLoading: true));

    await Future.wait([
      fetchStats(),
      fetchTrending(),
      fetchMyVideos(),
      fetchReceivedComments(),
      fetchCategories(),
    ]);

    emit(state.copyWith(isLoading: false));
  }

  void changeSection(CreatorSection section) {
    emit(state.copyWith(currentSection: section));
  }

  void setVideoStatusFilter(int? status) {
    emit(state.copyWith(videoStatusFilter: status));
  }

  Future<void> fetchStats() async {
    final result = await _creatorRemoteDataSource.getStats().run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (stats) => emit(state.copyWith(stats: stats)),
    );
  }

  Future<void> fetchTrending() async {
    final result = await _creatorRemoteDataSource.getTrending().run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (trending) => emit(state.copyWith(trendingData: trending)),
    );
  }

  Future<void> fetchMyVideos() async {
    const pageSize = 20;
    final result = await _videoRemoteDataSource
        .getMyVideos(page: 1, pageSize: pageSize)
        .run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (pageData) => emit(state.copyWith(
        myVideos: pageData.list,
        myVideosPage: 1,
        myVideosHasMore: 1 * pageSize < pageData.total,
      )),
    );
  }

  Future<void> fetchMoreVideos() async {
    if (state.myVideosIsLoadingMore || !state.myVideosHasMore) return;
    const pageSize = 20;
    final nextPage = state.myVideosPage + 1;
    emit(state.copyWith(myVideosIsLoadingMore: true));
    final result = await _videoRemoteDataSource
        .getMyVideos(page: nextPage, pageSize: pageSize)
        .run();
    result.fold(
      (failure) => emit(state.copyWith(
        myVideosIsLoadingMore: false,
        errorMessage: failure.message,
      )),
      (pageData) => emit(state.copyWith(
        myVideos: [...state.myVideos, ...pageData.list],
        myVideosPage: nextPage,
        myVideosHasMore: nextPage * pageSize < pageData.total,
        myVideosIsLoadingMore: false,
      )),
    );
  }

  Future<void> fetchReceivedComments() async {
    // 使用 comment feature 的 getReceivedComments，返回 PageData<CommentModel>
    final result = await _commentRemoteDataSource
        .getReceivedComments(page: 1, pageSize: 20)
        .run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (pageData) => emit(state.copyWith(receivedComments: pageData.list)),
    );
  }

  Future<void> fetchCategories() async {
    final result = await _videoRemoteDataSource.getCategories().run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (categories) => emit(state.copyWith(categories: categories)),
    );
  }

  Future<void> publishVideo({
    required String filePath,
    required String fileName,
    required List<int> bytes,
    required String title,
    required String description,
    required int categoryId,
    required bool isPublic,
    required bool allowComment,
  }) async {
    emit(
      state.copyWith(
        isUploading: true,
        uploadProgress: 0.0,
        uploadError: null,
        uploadSuccess: null,
      ),
    );

    final videoFile = MultipartFile.fromBytes(bytes, filename: fileName);

    final result = await _videoRemoteDataSource
        .uploadVideo(
          video: videoFile,
          title: title,
          description: description,
          categoryId: categoryId,
          isPublic: isPublic,
          allowComment: allowComment,
          onSendProgress: (count, total) {
            if (total > 0) {
              emit(state.copyWith(uploadProgress: count / total));
            }
          },
        )
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isUploading: false,
          uploadError: failure.message,
          uploadSuccess: false,
        ),
      ),
      (video) {
        emit(
          state.copyWith(
            isUploading: false,
            uploadProgress: 1.0,
            uploadSuccess: true,
          ),
        );
        fetchMyVideos(); // Refresh list
      },
    );
  }

  Future<void> updateVideo({
    required int id,
    String? title,
    String? description,
    int? categoryId,
    bool? isPublic,
    bool? allowComment,
  }) async {
    final result = await _videoRemoteDataSource
        .updateVideo(
          id: id,
          title: title,
          description: description,
          categoryId: categoryId,
          isPublic: isPublic,
          allowComment: allowComment,
        )
        .run();

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (video) => fetchMyVideos(), // 刷新列表
    );
  }

  Future<void> deleteVideo(int id) async {
    final result = await _videoRemoteDataSource.deleteVideo(id: id).run();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) => fetchMyVideos(), // 刷新列表
    );
  }

  void resetUploadStatus() {
    emit(
      state.copyWith(
        uploadProgress: 0.0,
        uploadError: null,
        uploadSuccess: null,
        isUploading: false,
      ),
    );
  }
}
