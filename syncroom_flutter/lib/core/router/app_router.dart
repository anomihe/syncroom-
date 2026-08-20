import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/welcome_screen.dart';
import '../../features/dj_booth/presentation/screens/dj_booth_screen.dart';
import '../../features/friends/presentation/screens/friend_requests_screen.dart';
import '../../features/friends/presentation/screens/friends_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/playlist/presentation/screens/playlist_detail_screen.dart';
import '../../features/playlist/presentation/screens/playlists_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/room/presentation/screens/create_room_screen.dart';
import '../../features/room/presentation/screens/join_room_screen.dart';
import '../../features/room/presentation/screens/room_screen.dart';
import '../../features/schedule/presentation/screens/schedule_set_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../main.dart';

/// `/splash` alone decides where an authenticated user lands (onboarding vs
/// home) — login/register navigate directly on success so that transition
/// doesn't get intercepted by a redirect back through splash.
final appRouter = GoRouter(
  initialLocation: '/splash',
  refreshListenable: client.auth.authInfoListenable,
  redirect: (context, state) {
    final isAuthenticated = client.auth.isAuthenticated;
    final path = state.matchedLocation;
    final isPublicRoute =
        path == '/splash' ||
        path == '/welcome' ||
        path == '/login' ||
        path == '/register' ||
        path == '/join-room';

    if (!isAuthenticated && !isPublicRoute) return '/welcome';
    return null;
  },
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/create-room',
      builder: (context, state) => const CreateRoomScreen(),
    ),
    GoRoute(
      path: '/join-room',
      builder: (context, state) => JoinRoomScreen(
        initialCode: state.uri.queryParameters['code'],
      ),
    ),
    GoRoute(
      path: '/room/:roomId',
      builder: (context, state) => RoomScreen(
        roomId: UuidValue.withValidation(state.pathParameters['roomId']!),
      ),
    ),
    GoRoute(path: '/search', builder: (context, state) => const SearchScreen()),
    GoRoute(
      path: '/schedule-set',
      builder: (context, state) => const ScheduleSetScreen(),
    ),
    GoRoute(
      path: '/friends',
      builder: (context, state) => const FriendsScreen(),
    ),
    GoRoute(
      path: '/friends/requests',
      builder: (context, state) => const FriendRequestsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/playlists',
      builder: (context, state) => const PlaylistsScreen(),
    ),
    GoRoute(
      path: '/playlists/:playlistId',
      builder: (context, state) => PlaylistDetailScreen(
        playlistId: UuidValue.withValidation(
          state.pathParameters['playlistId']!,
        ),
      ),
    ),
    GoRoute(
      path: '/dj-booth',
      builder: (context, state) {
        final roomId = state.uri.queryParameters['roomId'];
        return DjBoothScreen(
          roomId: roomId == null ? null : UuidValue.withValidation(roomId),
        );
      },
    ),
  ],
);
