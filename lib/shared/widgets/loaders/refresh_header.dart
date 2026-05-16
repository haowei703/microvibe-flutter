import 'package:flutter/material.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class RefreshHeader extends StatelessWidget {
  const RefreshHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomHeader(
      height: 80,
      builder: (context, mode) {
        return const LoadingAnimation();
      },
    );
  }
}
