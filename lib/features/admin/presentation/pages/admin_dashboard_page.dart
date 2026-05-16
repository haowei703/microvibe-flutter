import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/admin/presentation/bloc/admin_cubit.dart';
import 'package:microvibe/features/admin/presentation/widgets/admin_sidebar.dart';
import 'package:microvibe/features/admin/presentation/widgets/video_audit_section.dart';
import 'package:microvibe/features/admin/presentation/widgets/user_management_section.dart';
import 'package:microvibe/features/admin/presentation/widgets/search_maintenance_section.dart';
import 'package:microvibe/features/admin/presentation/widgets/recommendation_section.dart';
import 'package:microvibe/features/admin/presentation/widgets/reports_section.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return const Scaffold(body: Center(child: Text('管理员后台仅在 Web 端可用')));
    }

    return BlocProvider(
      create: (context) => getIt<AdminCubit>(),
      child: Scaffold(
        body: Row(
          children: [
            const AdminSidebar(),
            Expanded(
              child: BlocBuilder<AdminCubit, AdminState>(
                builder: (context, state) {
                  switch (state.currentSection) {
                    case AdminSection.videoAudit:
                      return const VideoAuditSection();
                    case AdminSection.userManagement:
                      return const UserManagementSection();
                    case AdminSection.searchMaintenance:
                      return const SearchMaintenanceSection();
                    case AdminSection.recommendation:
                      return const RecommendationSection();
                    case AdminSection.reports:
                      return const ReportsSection();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
