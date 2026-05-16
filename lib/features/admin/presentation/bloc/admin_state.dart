part of 'admin_cubit.dart';

@freezed
sealed class AdminState with _$AdminState {
  const factory AdminState({
    @Default(AdminSection.videoAudit) AdminSection currentSection,
    @Default(false) bool isProcessing,
    String? errorMessage,
    String? successMessage,

    // 视频审核列表
    @Default([]) List<VideoModel> videos,
    @Default(1) int videoPage,
    @Default(0) int videoTotal,
    @Default(0) int? videoStatusFilter,

    // 用户管理列表
    @Default([]) List<UserModel> users,
    @Default(1) int userPage,
    @Default(0) int userTotal,
    String? userQuery,

    // 热搜列表
    @Default([]) List<Map<String, dynamic>> hotSearches,

    // 举报列表
    @Default([]) List<Map<String, dynamic>> reports,
    @Default(1) int reportPage,
    @Default(0) int reportTotal,
  }) = _AdminState;
}
