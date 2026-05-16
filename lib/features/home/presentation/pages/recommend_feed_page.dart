import 'package:flutter/material.dart';
import 'package:microvibe/features/video/presentation/pages/video_feed_page.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';

class RecommendFeedPage extends StatelessWidget {
  const RecommendFeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const VideoFeedPage(type: VideoFeedType.recommended);
  }
}
