import 'package:flutter/material.dart';
import 'package:microvibe/shared/widgets/animations/loading_animation.dart';

class LoadingOverlay {
  static OverlayEntry? _entry;

  static void show(BuildContext context) {
    dismiss();
    _entry = OverlayEntry(
      builder: (_) => Container(
        color: Colors.black.withValues(alpha: 0.3),
        child: const LoadingAnimation(),
      ),
    );
    Overlay.of(context).insert(_entry!);
  }

  static void dismiss() {
    _entry?.remove();
    _entry = null;
  }
}
