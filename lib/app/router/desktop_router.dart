import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/storage/secure_token_manager.dart';
import 'package:microvibe/core/utils/logger_utils.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/auth/presentation/pages/login_page.dart';
import 'package:microvibe/features/auth/presentation/pages/register_page.dart';
import 'package:microvibe/features/auth/presentation/pages/auth_callback_page.dart';
import 'package:microvibe/features/friends/presentation/pages/friends_page.dart';
import 'package:microvibe/features/portal/presentation/pages/portal_page.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:microvibe/features/profile/presentation/pages/setting_page.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/pages/video_feed_page.dart';
import 'package:microvibe/features/home/presentation/pages/following_feed_page.dart';
import 'package:microvibe/features/message/presentation/pages/messages_page.dart';
import 'package:microvibe/features/message/presentation/pages/chat_page.dart';
import 'package:microvibe/features/profile/presentation/pages/profile_page.dart';
import 'package:microvibe/features/video/presentation/pages/video_upload_page.dart';
import 'package:microvibe/features/creator/presentation/pages/creator_center_page.dart';
import 'package:microvibe/features/admin/presentation/pages/admin_dashboard_page.dart';

class DesktopRouter {
  DesktopRouter._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter _router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutePaths.recommended.path,
    redirect: (context, state) async {
      final protectedPaths = [
        RoutePaths.videoUpload.path,
        RoutePaths.creatorCenter.path,
        RoutePaths.adminDashboard.path,
        RoutePaths.settings.path,
      ];
      final location = state.matchedLocation;
      final needsAuth = protectedPaths.any((p) => location.startsWith(p));

      if (!needsAuth) return null;

      final tokenManager = getIt<SecureTokenManager>();
      final token = await tokenManager.getToken();
      final isLoggedIn = token != null && token.isNotEmpty;

      if (!isLoggedIn) {
        return '${RoutePaths.login.path}?redirectTo=${Uri.encodeComponent(location)}';
      }
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        pageBuilder: (context, state, navigationShell) => NoTransitionPage(
          child: PortalPage(navigationShell: navigationShell),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.recommended.path,
                builder: (context, state) =>
                    const VideoFeedPage(type: VideoFeedType.recommended),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.friends.path,
                builder: (context, state) => const FriendsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.following.path,
                builder: (context, state) => const FollowingFeedPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.messages.path,
                builder: (context, state) => const MessagesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.profile.path,
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: RoutePaths.chat.path,
        name: RoutePaths.chat.name,
        redirect: (context, state) {
          final conversationId = int.parse(
            state.pathParameters['conversationId']!,
          );
          final username = state.uri.queryParameters['username'];
          if (conversationId == 0 || username?.isEmpty == true) {
            LoggerUtils.d(
              "Conversation ID or username is missing, redirecting to messages page.",
            );
            return RoutePaths.messages.path;
          }
          return null;
        },
        builder: (context, state) {
          final conversationId = int.parse(
            state.pathParameters['conversationId']!,
          );
          final username = state.uri.queryParameters['username'] ?? '未知用户';
          return ChatPage(username: username, conversationId: conversationId);
        },
      ),
      GoRoute(
        path: RoutePaths.videoUpload.path,
        name: RoutePaths.videoUpload.name,
        builder: (context, state) => const VideoUploadPage(),
      ),
      GoRoute(
        path: RoutePaths.settings.path,
        name: RoutePaths.settings.name,
        builder: (context, state) {
          final authState = getIt<AuthBloc>().state;
          final user = authState.maybeWhen(
            authenticated: (u) => u,
            orElse: () => null,
          );
          if (user == null) return const SizedBox.shrink();
          return BlocProvider(
            create: (_) =>
                getIt<ProfileBloc>()
                  ..add(ProfileEvent.loadProfileWithUser(user: user)),
            child: SettingPage(user: user),
          );
        },
      ),
      GoRoute(
        path: RoutePaths.login.path,
        name: RoutePaths.login.name,
        builder: (context, state) {
          final redirectTo = state.uri.queryParameters['redirectTo'];
          return LoginPage(redirectTo: redirectTo);
        },
      ),
      GoRoute(
        path: RoutePaths.register.path,
        name: RoutePaths.register.name,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: RoutePaths.authCallback.path,
        name: RoutePaths.authCallback.name,
        builder: (context, state) {
          final token = state.uri.queryParameters['token'];
          final userId = state.uri.queryParameters['user_id'];
          return AuthCallbackPage(token: token, userId: userId);
        },
      ),
      GoRoute(
        path: RoutePaths.creatorCenter.path,
        name: RoutePaths.creatorCenter.name,
        builder: (context, state) => const CreatorCenterPage(),
      ),
      GoRoute(
        path: RoutePaths.adminDashboard.path,
        name: RoutePaths.adminDashboard.name,
        builder: (context, state) => const AdminDashboardPage(),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('页面未找到: ${state.matchedLocation}'))),
  );

  static GoRouter get router => _router;
}
