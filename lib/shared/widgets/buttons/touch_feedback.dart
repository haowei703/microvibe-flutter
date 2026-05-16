import 'package:flutter/material.dart';

/// 通用触摸反馈按钮，按下时背景变为浅灰色（非涟漪效果）
class TouchFeedback extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? pressedColor;
  final BorderRadius? borderRadius;
  final HitTestBehavior behavior;

  /// 按下效果最少持续时长，确保快速点击也能看到反馈
  final Duration minPressDuration;

  const TouchFeedback({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressedColor,
    this.borderRadius,
    this.behavior = HitTestBehavior.opaque,
    this.minPressDuration = const Duration(milliseconds: 120),
  });

  @override
  State<TouchFeedback> createState() => _TouchFeedbackState();
}

class _TouchFeedbackState extends State<TouchFeedback> {
  bool _pressed = false;

  void _handleTapDown(TapDownDetails _) {
    if (!mounted) return;
    setState(() => _pressed = true);
  }

  void _handleTapUp(TapUpDetails _) async {
    // 确保按下效果至少显示 minPressDuration
    await Future.delayed(widget.minPressDuration);
    if (!mounted) return;
    setState(() => _pressed = false);
    widget.onTap?.call();
  }

  void _handleTapCancel() async {
    await Future.delayed(widget.minPressDuration);
    if (!mounted) return;
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _pressed
        ? (widget.pressedColor ?? Colors.black.withValues(alpha: 0.04))
        : Colors.transparent;

    return GestureDetector(
      behavior: widget.behavior,
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onLongPress: widget.onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
        ),
        child: widget.child,
      ),
    );
  }
}
