import 'dart:async';
import 'package:flutter/material.dart';

class HoverMenu extends StatefulWidget {
  final Widget child;
  final Widget menu;
  final double width;
  final Offset offset;
  final Alignment targetAnchor;
  final Alignment followerAnchor;

  const HoverMenu({
    super.key,
    required this.child,
    required this.menu,
    this.width = 280,
    this.offset = const Offset(0, 8),
    this.targetAnchor = Alignment.bottomCenter,
    this.followerAnchor = Alignment.topCenter,
  });

  @override
  State<HoverMenu> createState() => _HoverMenuState();
}

class _HoverMenuState extends State<HoverMenu> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  Timer? _hideTimer;

  void _showMenu() {
    _hideTimer?.cancel();
    if (_overlayEntry != null || !mounted) return;

    // Use addPostFrameCallback to ensure we are not modifying the tree
    // during a MouseTracker update (which happens during the layout/paint phase).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_overlayEntry != null || !mounted) return;
      _overlayEntry = _createOverlayEntry();
      Overlay.of(context).insert(_overlayEntry!);
    });
  }

  void _hideMenu() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(milliseconds: 100), () {
      if (_overlayEntry != null) {
        _overlayEntry?.remove();
        _overlayEntry = null;
      }
    });
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Positioned(
        width: widget.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          targetAnchor: widget.targetAnchor,
          followerAnchor: widget.followerAnchor,
          offset: widget.offset,
          child: MouseRegion(
            onEnter: (_) => _hideTimer?.cancel(),
            onExit: (_) => _hideMenu(),
            child: Material(color: Colors.transparent, child: widget.menu),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: MouseRegion(
        onEnter: (_) => _showMenu(),
        onExit: (_) => _hideMenu(),
        child: widget.child,
      ),
    );
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }
}
