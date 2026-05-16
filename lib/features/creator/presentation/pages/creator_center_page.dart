import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/creator/presentation/bloc/creator_cubit.dart';
import 'package:microvibe/features/creator/presentation/widgets/creator_sidebar.dart';
import 'package:microvibe/features/creator/presentation/widgets/dashboard_section.dart';
import 'package:microvibe/features/creator/presentation/widgets/video_management_section.dart';
import 'package:microvibe/features/creator/presentation/widgets/comment_management_section.dart';
import 'package:microvibe/features/creator/presentation/widgets/creator_tools_section.dart';

class CreatorCenterPage extends StatelessWidget {
  const CreatorCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 仅允许在 Web 端完整显示
    if (!kIsWeb) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.web_asset_off, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              const Text('创作者中心仅支持在 Web 浏览器中访问'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('返回'),
              ),
            ],
          ),
        ),
      );
    }

    return BlocProvider(
      create: (context) => getIt<CreatorCubit>(),
      child: Scaffold(
        body: Row(
          children: [
            const CreatorSidebar(),
            Expanded(
              child: BlocBuilder<CreatorCubit, CreatorState>(
                builder: (context, state) {
                  switch (state.currentSection) {
                    case CreatorSection.dashboard:
                      return const DashboardSection();
                    case CreatorSection.content:
                      return const VideoManagementSection();
                    case CreatorSection.comment:
                      return const CommentManagementSection();
                    case CreatorSection.tools:
                      return const CreatorToolsSection();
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
