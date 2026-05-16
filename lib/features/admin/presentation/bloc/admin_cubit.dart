import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/admin/data/datasources/admin_remote_data_source.dart';
import 'package:microvibe/features/video/data/models/video_model.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:injectable/injectable.dart';

part 'admin_state.dart';
part 'admin_cubit.freezed.dart';

enum AdminSection {
  videoAudit,
  userManagement,
  searchMaintenance,
  recommendation,
  reports,
}

@injectable
class AdminCubit extends Cubit<AdminState> {
  final AdminRemoteDataSource _adminRemoteDataSource;

  AdminCubit(this._adminRemoteDataSource) : super(const AdminState()) {
    // 初始拉取数据
    fetchVideos();
  }

  void changeSection(AdminSection section) {
    emit(state.copyWith(currentSection: section));
    // 切换时根据需要拉取数据
    switch (section) {
      case AdminSection.videoAudit:
        if (state.videos.isEmpty) fetchVideos();
        break;
      case AdminSection.userManagement:
        if (state.users.isEmpty) fetchUsers();
        break;
      case AdminSection.searchMaintenance:
        if (state.hotSearches.isEmpty) fetchHotSearches();
        break;
      case AdminSection.reports:
        if (state.reports.isEmpty) fetchReports();
        break;
      default:
        break;
    }
  }

  // 获取视频列表
  Future<void> fetchVideos({int? status, int page = 1}) async {
    emit(state.copyWith(isProcessing: true, errorMessage: null));
    final result = await _adminRemoteDataSource
        .getAdminVideos(status: status ?? state.videoStatusFilter, page: page)
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (pageData) => emit(
        state.copyWith(
          isProcessing: false,
          videos: pageData.list,
          videoPage: page,
          videoTotal: pageData.total,
          videoStatusFilter: status ?? state.videoStatusFilter,
        ),
      ),
    );
  }

  // 获取用户列表
  Future<void> fetchUsers({String? query, int page = 1}) async {
    emit(state.copyWith(isProcessing: true, errorMessage: null));
    final result = await _adminRemoteDataSource
        .getAdminUsers(query: query ?? state.userQuery, page: page)
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (pageData) => emit(
        state.copyWith(
          isProcessing: false,
          users: pageData.list,
          userPage: page,
          userTotal: pageData.total,
          userQuery: query ?? state.userQuery,
        ),
      ),
    );
  }

  // 获取热搜列表
  Future<void> fetchHotSearches() async {
    emit(state.copyWith(isProcessing: true, errorMessage: null));
    final result = await _adminRemoteDataSource.getAdminHotSearch().run();

    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (list) => emit(state.copyWith(isProcessing: false, hotSearches: list)),
    );
  }

  // 获取举报列表
  Future<void> fetchReports({int page = 1}) async {
    emit(state.copyWith(isProcessing: true, errorMessage: null));
    final result = await _adminRemoteDataSource
        .getAdminReports(page: page)
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (pageData) => emit(
        state.copyWith(
          isProcessing: false,
          reports: pageData.list,
          reportPage: page,
          reportTotal: pageData.total,
        ),
      ),
    );
  }

  // 内容审核
  Future<void> auditVideo(int id, int status) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource.auditVideo(id, status).run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) {
        emit(state.copyWith(isProcessing: false, successMessage: '视频审核状态已更新'));
        fetchVideos(); // 刷新当前列表
      },
    );
  }

  Future<void> auditComment(int id, int status) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource.auditComment(id, status).run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) => emit(
        state.copyWith(isProcessing: false, successMessage: '评论审核状态已更新'),
      ),
    );
  }

  // 用户管控
  Future<void> updateUserStatus(int id, int status) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource
        .updateUserStatus(id, status)
        .run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) {
        emit(state.copyWith(isProcessing: false, successMessage: '用户状态更新成功'));
        fetchUsers(); // 刷新当前列表
      },
    );
  }

  // 推荐干预
  Future<void> setVideoTop(int id, bool isTop) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource.setVideoTop(id, isTop).run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) => emit(
        state.copyWith(
          isProcessing: false,
          successMessage: isTop ? '已置顶' : '已取消置顶',
        ),
      ),
    );
  }

  Future<void> setVideoWeight(int id, double weight) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource
        .setVideoWeight(id, weight)
        .run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) =>
          emit(state.copyWith(isProcessing: false, successMessage: '热度权重已调整')),
    );
  }

  // 搜索维护
  Future<void> deleteHotSearch(String keyword) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource.deleteHotSearch(keyword).run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) {
        emit(state.copyWith(isProcessing: false, successMessage: '热搜项已删除'));
        fetchHotSearches(); // 刷新
      },
    );
  }

  Future<void> updateHotSearchWeight(String keyword, int count) async {
    emit(
      state.copyWith(
        isProcessing: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _adminRemoteDataSource
        .updateHotSearchWeight(keyword, count)
        .run();
    result.fold(
      (failure) => emit(
        state.copyWith(isProcessing: false, errorMessage: failure.message),
      ),
      (_) {
        emit(state.copyWith(isProcessing: false, successMessage: '热搜权重已更新'));
        fetchHotSearches(); // 刷新
      },
    );
  }

  void clearMessages() {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }
}
