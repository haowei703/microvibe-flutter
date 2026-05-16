import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/core/storage/secure_token_manager.dart';
import 'package:microvibe/core/utils/logger_utils.dart';
import 'package:microvibe/features/auth/presentation/pages/login_page.dart';
import 'package:microvibe/features/auth/presentation/pages/register_page.dart';
import 'package:microvibe/features/auth/presentation/pages/auth_callback_page.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:microvibe/features/friends/presentation/pages/friends_page.dart';
import 'package:microvibe/features/home/presentation/pages/following_feed_page.dart';
import 'package:microvibe/features/home/presentation/pages/home_page.dart';
import 'package:microvibe/features/home/presentation/pages/recommend_feed_page.dart';
import 'package:microvibe/features/portal/presentation/pages/portal_page.dart';
import 'package:microvibe/features/message/presentation/pages/messages_page.dart';
import 'package:microvibe/features/message/presentation/pages/chat_page.dart';
import 'package:microvibe/features/message/presentation/pages/interactions_page.dart';
import 'package:microvibe/features/video/presentation/bloc/video_action_signals.dart';
import 'package:microvibe/features/video/presentation/bloc/video_feed_bloc.dart';
import 'package:microvibe/features/video/presentation/pages/video_detail_feed_page.dart';
import 'package:microvibe/features/profile/presentation/pages/profile_page.dart';
import 'package:microvibe/features/profile/presentation/pages/user_profile_page.dart';
import 'package:microvibe/features/profile/presentation/pages/follow_list_page.dart';
import 'package:microvibe/features/profile/presentation/pages/history_page.dart';
import 'package:microvibe/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:microvibe/features/profile/presentation/pages/edit_bio_page.dart';
import 'package:microvibe/features/profile/presentation/pages/setting_page.dart';
import 'package:microvibe/features/profile/presentation/pages/province_selection_page.dart';
import 'package:microvibe/features/profile/presentation/pages/city_selection_page.dart';
import 'package:microvibe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:microvibe/features/video/presentation/pages/video_upload_page.dart';
import 'package:microvibe/features/search/presentation/pages/search_page.dart';
import 'package:microvibe/features/search/presentation/pages/search_results_page.dart';

class MobileRouter {
  MobileRouter._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter _router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutePaths.recommended.path,
    redirect: (context, state) async {
      final protectedPaths = [
        RoutePaths.videoUpload.path,
        RoutePaths.history.path,
        RoutePaths.editProfile.path,
        RoutePaths.editBio.path,
        RoutePaths.selectProvince.path,
        RoutePaths.selectCity.path,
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
              StatefulShellRoute.indexedStack(
                pageBuilder: (context, state, navigationShell) =>
                    NoTransitionPage(
                      child: HomePage(navigationShell: navigationShell),
                    ),
                branches: [
                  // 关注页
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: RoutePaths.following.path,
                        builder: (context, state) => const FollowingFeedPage(),
                      ),
                    ],
                  ),
                  // 推荐页
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: RoutePaths.recommended.path,
                        builder: (context, state) => const RecommendFeedPage(),
                      ),
                    ],
                  ),
                ],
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
        path: RoutePaths.interactions.path,
        name: RoutePaths.interactions.name,
        builder: (context, state) => const InteractionsPage(),
      ),
      GoRoute(
        path: RoutePaths.videoDetail.path,
        name: RoutePaths.videoDetail.name,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          if (extra.containsKey('videoId')) {
            final bloc = getIt<VideoFeedBloc>()
              ..feedType = VideoFeedType.detail
              ..add(
                VideoFeedEvent.loadSingleVideo(
                  videoId: extra['videoId'] as int,
                ),
              );
            return VideoDetailFeedPage(bloc: bloc, initialIndex: 0);
          }
          return VideoDetailFeedPage(
            bloc: extra['bloc'] as VideoFeedBloc,
            initialIndex: extra['index'] as int? ?? 0,
          );
        },
      ),
      GoRoute(
        path: RoutePaths.history.path,
        name: RoutePaths.history.name,
        builder: (context, state) => const HistoryPage(),
      ),
      GoRoute(
        path: RoutePaths.editProfile.path,
        name: RoutePaths.editProfile.name,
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
            child: EditProfilePage(user: user),
          );
        },
      ),
      GoRoute(
        path: RoutePaths.editBio.path,
        name: RoutePaths.editBio.name,
        builder: (context, state) {
          final initialBio = state.extra as String?;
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
            child: EditBioPage(initialBio: initialBio),
          );
        },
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
        path: RoutePaths.selectProvince.path,
        name: RoutePaths.selectProvince.name,
        builder: (context, state) => const ProvinceSelectionPage(),
      ),
      GoRoute(
        path: '${RoutePaths.selectCity.path}/:province',
        name: RoutePaths.selectCity.name,
        builder: (context, state) {
          final province = state.pathParameters['province']!;
          return CitySelectionPage(province: province);
        },
      ),
      GoRoute(
        path: RoutePaths.videoUpload.path,
        name: RoutePaths.videoUpload.name,
        builder: (context, state) => const VideoUploadPage(),
      ),
      GoRoute(
        path: RoutePaths.userProfile.path,
        name: RoutePaths.userProfile.name,
        builder: (context, state) {
          final userId = int.parse(state.pathParameters['userId']!);
          return UserProfilePage(userId: userId);
        },
      ),
      GoRoute(
        path: RoutePaths.followList.path,
        name: RoutePaths.followList.name,
        builder: (context, state) {
          final userId = int.parse(state.pathParameters['userId']!);
          final initialTab =
              int.tryParse(state.uri.queryParameters['tab'] ?? '0') ?? 0;
          final nickname = state.uri.queryParameters['nickname'] ?? '用户';
          return FollowListPage(
            title: nickname,
            userId: userId,
            initialTab: initialTab,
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
        path: RoutePaths.search.path,
        name: RoutePaths.search.name,
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: RoutePaths.searchResults.path,
        name: RoutePaths.searchResults.name,
        builder: (context, state) {
          final keyword = state.uri.queryParameters['q'] ?? '';
          return SearchResultsPage(keyword: keyword);
        },
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('页面未找到: ${state.matchedLocation}'))),
  );

  static GoRouter get router => _router;
}
