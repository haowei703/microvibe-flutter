import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/core/utils/app_info_utils.dart';
import 'package:microvibe/core/utils/toast_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/theme/app_theme.dart';
import 'app/theme/theme_manager.dart';
import 'app/router/mobile_router.dart';
import 'app/router/desktop_router.dart';
import 'core/utils/logger_utils.dart';
import 'core/utils/platform_utils.dart';
import 'core/utils/deep_link_utils.dart';
import 'core/services/deep_link_service.dart';
import 'package:media_kit/media_kit.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'dart:ui';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/notification/presentation/bloc/notification_bloc.dart';
import 'package:responsive_framework/responsive_framework.dart';

// Web 端不可用的 native 库，条件导入
import 'package:window_manager/window_manager.dart'
    if (dart.library.html) 'package:microvibe/core/stubs/window_manager_stub.dart';
import 'dart:io'
    if (dart.library.html) 'package:microvibe/core/stubs/io_stub.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Single Instance Check (Windows)
  if (PlatformUtils.isWindows) {
    if (await DeepLinkUtils.shouldExitSecondInstance(args)) {
      exit(0);
    }
  }

  // 2. Media Kit Initialization
  MediaKit.ensureInitialized();

  // 3. Timeago Locale Configuration
  timeago.setLocaleMessages('zh_CN', timeago.ZhCnMessages());

  // 3. Desktop Window Initialization
  if (PlatformUtils.isDesktop) {
    await windowManager.ensureInitialized();
    WindowOptions windowOptions = const WindowOptions(
      size: Size(1280, 720),
      minimumSize: Size(800, 600),
      center: true,
      backgroundColor: Colors.transparent,
      skipTaskbar: false,
      titleBarStyle: TitleBarStyle.normal,
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }

  // 4. Dependencies & Services
  await configureDependencies();

  // 5. App Services Initialization
  getIt<DeepLinkService>().initialize();

  // 6. System & Storage Initialization
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  final prefs = await SharedPreferences.getInstance();
  await AppInfoUtils.initialize();

  LoggerUtils.i('MicroVibe App starting...');
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit(prefs)),
        BlocProvider(
          create: (context) =>
              getIt<AuthBloc>()..add(const AuthEvent.appStarted()),
        ),
        BlocProvider(create: (context) => getIt<NotificationBloc>()),
      ],
      child: ScreenUtilInit(
        designSize: PlatformUtils.isMobile
            ? const Size(402, 874)
            : const Size(1440, 900), // 为桌面/Web端使用更大的参考尺寸
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocListener<AuthBloc, AuthState>(
            listenWhen: (prev, curr) {
              // 只在认证状态切换时触发，避免用户资料更新（如改简介、昵称）也重连 socket
              final wasAuth = prev.maybeWhen(
                authenticated: (_) => true,
                orElse: () => false,
              );
              final isAuth = curr.maybeWhen(
                authenticated: (_) => true,
                orElse: () => false,
              );
              return wasAuth != isAuth;
            },
            listener: (context, state) {
              state.maybeWhen(
                authenticated: (_) {
                  context.read<NotificationBloc>().add(
                    const NotificationEvent.startWatching(),
                  );
                },
                unauthenticated: (_) {
                  context.read<NotificationBloc>().add(
                    const NotificationEvent.stopWatching(),
                  );
                },
                orElse: () {},
              );
            },
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                return MaterialApp.router(
                  title: 'MicroVibe',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: themeMode,
                  scrollBehavior: AppScrollBehavior(),
                  routerConfig: PlatformUtils.isMobile
                      ? MobileRouter.router
                      : DesktopRouter.router,
                  builder: (context, child) {
                    return ResponsiveBreakpoints.builder(
                      child: Builder(
                        builder: (context) {
                          return Overlay(
                            initialEntries: [
                              OverlayEntry(
                                builder: (ctx) {
                                  ToastUtils.init(ctx);
                                  return child ?? const SizedBox.shrink();
                                },
                              ),
                            ],
                          );
                        },
                      ),
                      breakpoints: [
                        const Breakpoint(start: 0, end: 450, name: MOBILE),
                        const Breakpoint(start: 451, end: 900, name: TABLET),
                        const Breakpoint(start: 901, end: 1920, name: DESKTOP),
                        const Breakpoint(
                          start: 1921,
                          end: double.infinity,
                          name: '4K',
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}
