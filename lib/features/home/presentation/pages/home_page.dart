import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/features/video/presentation/controllers/video_playback_manager.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_bus.dart';
import 'package:remixicon/remixicon.dart';

class HomePage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomePage({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return _HomeView(navigationShell: navigationShell);
  }
}

class _HomeView extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const _HomeView({required this.navigationShell});

  @override
  State<StatefulWidget> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  StreamSubscription? _refreshSubscription;
  final Set<int> _refreshingIndices = {};

  @override
  void initState() {
    super.initState();
    _refreshSubscription = getIt<VideoActionBus>().signals.listen((signal) {
      if (signal is RefreshFinishedSignal) {
        int index = -1;
        if (signal.type == VideoFeedType.following) {
          index = 0;
        } else if (signal.type == VideoFeedType.recommended) {
          index = 1;
        }
        if (index != -1 && mounted) {
          setState(() {
            _refreshingIndices.remove(index);
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _refreshSubscription?.cancel();
    super.dispose();
  }

  void _onTabTap(int index) {
    if (index == widget.navigationShell.currentIndex) {
      final type = index == 0
          ? VideoFeedType.following
          : VideoFeedType.recommended;

      if (_refreshingIndices.contains(index)) return;

      setState(() {
        _refreshingIndices.add(index);
      });
      getIt<VideoActionBus>().fire(RefreshFeedSignal(type));
    } else {
      getIt<VideoPlaybackManager>().pauseGlobal();
      widget.navigationShell.goBranch(index, initialLocation: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _TabItem(
              text: '关注',
              isSelected: widget.navigationShell.currentIndex == 0,
              isRefreshing: _refreshingIndices.contains(0),
              onTap: () => _onTabTap(0),
            ),
            SizedBox(
              width: ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                  ? 24
                  : 24.w,
            ),
            _TabItem(
              text: '推荐',
              isSelected: widget.navigationShell.currentIndex == 1,
              isRefreshing: _refreshingIndices.contains(1),
              onTap: () => _onTabTap(1),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.white),
            onPressed: () {
              context.push(RoutePaths.search.path);
            },
          ),
        ],
      ),
      body: widget.navigationShell,
    );
  }
}

class _TabItem extends StatefulWidget {
  final String text;
  final bool isSelected;
  final bool isRefreshing;
  final VoidCallback onTap;

  const _TabItem({
    required this.text,
    required this.isSelected,
    required this.onTap,
    this.isRefreshing = false,
  });

  @override
  State<_TabItem> createState() => _TabItemState();
}

class _TabItemState extends State<_TabItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    if (widget.isRefreshing) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(_TabItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRefreshing && !oldWidget.isRefreshing) {
      _controller.repeat();
    } else if (!widget.isRefreshing && oldWidget.isRefreshing) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Text/Loading layer
          SizedBox(
            height: ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                ? 24
                : 24.h,
            child: Center(
              child: widget.isRefreshing
                  ? RotationTransition(
                      turns: _controller,
                      child: Icon(
                        Remix.loader_2_line,
                        size:
                            ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                            ? 18
                            : 18.sp,
                        color: AppColors.white,
                      ),
                    )
                  : Text(
                      widget.text,
                      style: AppTextStyles.titleMedium.copyWith(
                        fontSize:
                            ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                            ? 18
                            : 18.sp,
                        color: widget.isSelected
                            ? AppColors.white
                            : AppColors.white.withValues(alpha: 0.7),
                        fontWeight: widget.isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
            ),
          ),
          // Indicator layer (Fixed height)
          Container(
            margin: EdgeInsets.only(
              top: ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                  ? 4
                  : 4.h,
            ),
            width: ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                ? 20
                : 20.w,
            height: ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                ? 3
                : 3.h,
            decoration: BoxDecoration(
              color: widget.isSelected ? AppColors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(
                ResponsiveBreakpoints.of(context).largerThan(MOBILE)
                    ? 1.5
                    : 1.5.r,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
