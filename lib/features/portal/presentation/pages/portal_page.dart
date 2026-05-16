import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/features/portal/presentation/bloc/portal_bloc.dart';
import 'package:microvibe/features/notification/presentation/bloc/notification_bloc.dart';
import 'package:microvibe/features/portal/presentation/widgets/bottom_nav_bar.dart';
import 'package:microvibe/features/portal/presentation/widgets/desktop_sidebar.dart';
import 'package:microvibe/features/portal/presentation/widgets/desktop_top_bar.dart';

import 'package:microvibe/features/video/presentation/controllers/video_playback_manager.dart';

class PortalPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const PortalPage({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<PortalBloc>(),
      child: _PortalShell(navigationShell: navigationShell),
    );
  }
}

class _PortalShell extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const _PortalShell({required this.navigationShell});

  @override
  State<_PortalShell> createState() => _PortalShellState();
}

class _PortalShellState extends State<_PortalShell> {
  // 移动端导航项（包含"首页"）
  List<BottomNavItem> get _mobileItems => [
    BottomNavItem(
      label: '首页',
      iconPath: 'ic_tab_video.png',
      routePath: '/home',
    ),
    BottomNavItem(
      label: '朋友',
      iconPath: 'ic_tab_friend.png',
      routePath: '/friends',
    ),
    BottomNavItem(
      label: '消息',
      iconPath: 'ic_tab_message.png',
      routePath: '/messages',
    ),
    BottomNavItem(
      label: '我的',
      iconPath: 'ic_tab_profile.png',
      routePath: '/profile',
    ),
  ];

  // 桌面端导航项（不包含"首页"，直接显示推荐、关注等）
  List<BottomNavItem> get _desktopItems => [
    const BottomNavItem(
      label: '推荐',
      iconPath: 'ic_tab_video.png',
      routePath: '/home/videoFeed',
    ),
    const BottomNavItem(
      label: '朋友',
      iconPath: 'ic_tab_friend.png',
      routePath: '/friends',
    ),
    const BottomNavItem(
      label: '关注',
      iconPath: 'ic_tab_follow.png',
      routePath: '/following',
    ),
    const BottomNavItem(
      label: '我的',
      iconPath: 'ic_tab_profile.png',
      routePath: '/profile',
    ),
  ];

  int _currentIndex = 0;

  RouteInformationProvider? _routeInfoProvider;

  @override
  void initState() {
    super.initState();
    // 初始化时也调用一次，确保初始状态正确
    WidgetsBinding.instance.addPostFrameCallback((_) => _onRouteChanged());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_routeInfoProvider == null) {
      _routeInfoProvider = GoRouter.of(context).routeInformationProvider;
      _routeInfoProvider!.addListener(_onRouteChanged);
    }
  }

  @override
  void dispose() {
    _routeInfoProvider?.removeListener(_onRouteChanged);
    super.dispose();
  }

  void _onRouteChanged() {
    // 路由变化时触发重建
    if (!mounted) return;

    final location = GoRouter.of(
      context,
    ).routeInformationProvider.value.uri.toString();

    // 根据当前的 location 更新 currentIndex
    int newIndex = widget.navigationShell.currentIndex;
    final items = PlatformUtils.isDesktop || PlatformUtils.isWeb
        ? _desktopItems
        : _mobileItems;

    final isDesktop = PlatformUtils.isDesktop || PlatformUtils.isWeb;

    if (location.startsWith(items[0].routePath)) {
      newIndex = 0;
    } else if (location.startsWith(items[1].routePath)) {
      newIndex = 1;
    } else if (location.startsWith(items[2].routePath)) {
      newIndex = isDesktop ? 2 : 3;
    } else if (location.startsWith('/messages')) {
      newIndex = 3;
    } else if (location.startsWith('/profile')) {
      newIndex = 4;
    }

    if (_currentIndex != newIndex) {
      setState(() {
        _currentIndex = newIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = PlatformUtils.isDesktop || PlatformUtils.isWeb;

    return BlocBuilder<PortalBloc, PortalState>(
      builder: (context, portalState) {
        return BlocBuilder<NotificationBloc, NotificationState>(
          builder: (context, notifState) {
            final mobileItemsWithBadges = [
              _mobileItems[0],
              _mobileItems[1],
              _mobileItems[2].copyWith(
                badgeCount: notifState.unreadMessageCount,
              ),
              _mobileItems[3],
            ];

            final desktopItemsWithBadges = [
              _desktopItems[0],
              _desktopItems[1],
              _desktopItems[2],
              _desktopItems[3].copyWith(
                badgeCount: notifState.unreadMessageCount,
              ),
            ];

            return Scaffold(
              backgroundColor:
                  (widget.navigationShell.currentIndex == 0 ||
                      widget.navigationShell.currentIndex == 1)
                  ? Colors.black
                  : Colors.white,
              body: isDesktop
                  ? Row(
                      children: [
                        DesktopSidebar(
                          currentIndex: widget.navigationShell.currentIndex,
                          items: desktopItemsWithBadges,
                          onTap: (index) {
                            // Desktop mapping: 0->0, 1->1, 2->2, 3->4
                            final branchIndex = index == 3 ? 4 : index;
                            getIt<VideoPlaybackManager>().pauseGlobal();
                            widget.navigationShell.goBranch(
                              branchIndex,
                              initialLocation: false,
                            );
                          },
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              const DesktopTopBar(),
                              Expanded(child: widget.navigationShell),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Expanded(child: widget.navigationShell),
                        BottomNavBar(
                          currentIndex: widget.navigationShell.currentIndex,
                          items: mobileItemsWithBadges,
                          isHomeTab:
                              widget.navigationShell.currentIndex == 0 ||
                              widget.navigationShell.currentIndex == 1,
                          onTap: (index) {
                            getIt<VideoPlaybackManager>().pauseGlobal();
                            widget.navigationShell.goBranch(
                              index,
                              initialLocation: false,
                            );
                          },
                        ),
                      ],
                    ),
            );
          },
        );
      },
    );
  }
}
