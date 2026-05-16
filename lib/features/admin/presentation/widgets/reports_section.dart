import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:remixicon/remixicon.dart';

class ReportsSection extends StatelessWidget {
  const ReportsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.all(40.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: 32.h),
          Expanded(
            child: BlocBuilder<AdminCubit, AdminState>(
              builder: (context, state) {
                if (state.isProcessing && state.reports.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.reports.isEmpty) {
                  return const Center(child: Text('当前没有待处理的举报记录'));
                }

                return Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.02)
                        : Colors.black.withValues(alpha: 0.01),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isDark ? Colors.white10 : Colors.black12,
                    ),
                  ),
                  child: ListView.separated(
                    itemCount: state.reports.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      color: isDark ? Colors.white10 : Colors.black12,
                    ),
                    itemBuilder: (context, index) {
                      final report = state.reports[index];
                      return ListTile(
                        contentPadding: EdgeInsets.all(16.w),
                        leading: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Remix.error_warning_line,
                            color: Colors.red,
                          ),
                        ),
                        title: Text(
                          '举报类型: ${report['type'] ?? '违规内容'}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 4.h),
                            Text('详情: ${report['content'] ?? '未提供详情'}'),
                            SizedBox(height: 4.h),
                            Text(
                              '目标 ID: ${report['target_id']}',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextButton(
                              onPressed: () {}, // 详情查看逻辑
                              child: const Text('查看详情'),
                            ),
                            SizedBox(width: 8.w),
                            ElevatedButton(
                              onPressed: () {}, // 处理逻辑
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('处理'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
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
          '举报处理',
          style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        const Text(
          '处理用户提交的违规举报记录，优先维护社区环境',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildPagination(BuildContext context) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        final totalPages = (state.reportTotal / 20).ceil();
        if (totalPages <= 1) return const SizedBox.shrink();

        return Padding(
          padding: EdgeInsets.only(top: 24.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: state.reportPage > 1
                    ? () => context.read<AdminCubit>().fetchReports(
                        page: state.reportPage - 1,
                      )
                    : null,
                icon: const Icon(Remix.arrow_left_s_line),
              ),
              Text('第 ${state.reportPage} / $totalPages 页'),
              IconButton(
                onPressed: state.reportPage < totalPages
                    ? () => context.read<AdminCubit>().fetchReports(
                        page: state.reportPage + 1,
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
