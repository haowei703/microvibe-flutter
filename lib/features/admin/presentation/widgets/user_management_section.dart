import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:microvibe/features/auth/data/models/user_model.dart';
import 'package:remixicon/remixicon.dart';

class UserManagementSection extends StatelessWidget {
  const UserManagementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(40.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: 32.h),
          _buildSearchBox(context),
          SizedBox(height: 24.h),
          Expanded(child: _buildUserTable(context)),
          _buildPagination(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '用户管理',
          style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        const Text(
          '搜索特定违规用户，查看其账号状态并执行禁言或封号操作',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildSearchBox(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: 400.w,
      child: TextField(
        decoration: InputDecoration(
          hintText: '搜索用户名、昵称或邮箱',
          prefixIcon: const Icon(Remix.search_2_line),
          filled: true,
          fillColor: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.02),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
        ),
        onSubmitted: (val) => context.read<AdminCubit>().fetchUsers(query: val),
      ),
    );
  }

  Widget _buildUserTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        if (state.isProcessing && state.users.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.users.isEmpty) {
          return const Center(child: Text('未找到匹配的用户记录'));
        }

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.02)
                : Colors.black.withValues(alpha: 0.01),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: DataTable(
                      columnSpacing: 40.w,
                      horizontalMargin: 24.w,
                      columns: const [
                        DataColumn(label: Text('用户')),
                        DataColumn(label: Text('ID')),
                        DataColumn(label: Text('邮箱')),
                        DataColumn(label: Text('状态')),
                        DataColumn(label: Text('操作')),
                      ],
                      rows: state.users
                          .map((user) => _buildDataRow(context, user))
                          .toList(),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  DataRow _buildDataRow(BuildContext context, UserModel user) {
    final String? avatar = user.avatar;
    final String nickname = user.nickname ?? '匿名用户';
    final int status = user.status;

    return DataRow(
      cells: [
        DataCell(
          Row(
            children: [
              CircleAvatar(
                radius: 16.r,
                backgroundImage: (avatar != null && avatar.isNotEmpty)
                    ? NetworkImage(avatar)
                    : null,
                child: (avatar == null || avatar.isEmpty)
                    ? const Icon(Remix.user_line, size: 16)
                    : null,
              ),
              SizedBox(width: 12.w),
              Text(nickname),
            ],
          ),
        ),
        DataCell(Text(user.id.toString())),
        DataCell(Text(user.email ?? '-')),
        DataCell(_buildStatusBadge(status)),
        DataCell(
          Row(
            children: [
              if (status == 1)
                TextButton(
                  onPressed: () =>
                      context.read<AdminCubit>().updateUserStatus(user.id, 0),
                  child: const Text('封禁', style: TextStyle(color: Colors.red)),
                )
              else
                TextButton(
                  onPressed: () =>
                      context.read<AdminCubit>().updateUserStatus(user.id, 1),
                  child: const Text(
                    '解封',
                    style: TextStyle(color: Colors.green),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(int status) {
    final bool isNormal = status == 1;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: (isNormal ? Colors.green : Colors.red).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        isNormal ? '正常' : '已封禁',
        style: TextStyle(
          color: isNormal ? Colors.green : Colors.red,
          fontSize: 11.sp,
        ),
      ),
    );
  }

  Widget _buildPagination(BuildContext context) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        final totalPages = (state.userTotal / 20).ceil();
        if (totalPages <= 1) return const SizedBox.shrink();

        return Padding(
          padding: EdgeInsets.only(top: 24.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: state.userPage > 1
                    ? () => context.read<AdminCubit>().fetchUsers(
                        page: state.userPage - 1,
                      )
                    : null,
                icon: const Icon(Remix.arrow_left_s_line),
              ),
              Text('第 ${state.userPage} / $totalPages 页'),
              IconButton(
                onPressed: state.userPage < totalPages
                    ? () => context.read<AdminCubit>().fetchUsers(
                        page: state.userPage + 1,
                      )
                    : null,
                icon: const Icon(Remix.arrow_right_s_line),
              ),
            ],
          ),
        );
      },
    );
  }
}
