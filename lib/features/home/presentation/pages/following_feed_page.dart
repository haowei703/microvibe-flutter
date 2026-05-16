import 'package:flutter/material.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/pages/video_feed_page.dart';

class FollowingFeedPage extends StatelessWidget {
  const FollowingFeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 桌面端使用的关注页，直接复用 VideoFeedPage 并指定类型
    return const VideoFeedPage(type: VideoFeedType.following);
  }
}
