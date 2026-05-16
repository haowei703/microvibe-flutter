import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:remixicon/remixicon.dart';

class SearchMaintenanceSection extends StatelessWidget {
  const SearchMaintenanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(40.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: 32.h),
          Expanded(child: _buildHotSearchTable(context)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '热搜维护',
          style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        const Text(
          '实时查看和维护系统热搜词榜单，管理员可删除违规词或手动干预排名',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildHotSearchTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        if (state.isProcessing && state.hotSearches.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.hotSearches.isEmpty) {
          return const Center(child: Text('暂无热搜关键词数据'));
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
                      columnSpacing: 60.w,
                      horizontalMargin: 24.w,
                      columns: const [
                        DataColumn(label: Text('排名')),
                        DataColumn(label: Text('关键词')),
                        DataColumn(label: Text('热度分')),
                        DataColumn(label: Text('操作')),
                      ],
                      rows: state.hotSearches.asMap().entries.map((entry) {
                        final index = entry.key;
                        final data = entry.value;
                        return _buildDataRow(context, index + 1, data);
                      }).toList(),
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

  DataRow _buildDataRow(
    BuildContext context,
    int rank,
    Map<String, dynamic> data,
  ) {
    final keyword = data['keyword'] as String? ?? '-';
    final count = data['count'] as int? ?? 0;

    return DataRow(
      cells: [
        DataCell(
          Text(
            rank.toString(),
            style: TextStyle(
              fontWeight: rank <= 3 ? FontWeight.bold : FontWeight.normal,
              color: rank <= 3 ? Colors.orange : null,
            ),
          ),
        ),
        DataCell(Text(keyword)),
        DataCell(Text(count.toString())),
        DataCell(
          Row(
            children: [
              IconButton(
                tooltip: '调整权重',
                icon: const Icon(Remix.edit_line, size: 18),
                onPressed: () => _showWeightDialog(context, keyword, count),
              ),
              IconButton(
                tooltip: '删除',
                icon: const Icon(
                  Remix.delete_bin_line,
                  color: Colors.red,
                  size: 18,
                ),
                onPressed: () => _confirmDelete(context, keyword),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showWeightDialog(
    BuildContext context,
    String keyword,
    int currentCount,
  ) {
    final controller = TextEditingController(text: currentCount.toString());
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('调整热搜权重: $keyword'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: '目标搜索计数值'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              final count = int.tryParse(controller.text);
              if (count != null) {
                context.read<AdminCubit>().updateHotSearchWeight(
                  keyword,
                  count,
                );
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('更新'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, String keyword) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要将 "$keyword" 从热搜榜中移除吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              context.read<AdminCubit>().deleteHotSearch(keyword);
              Navigator.pop(dialogContext);
            },
            child: const Text('删除', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
