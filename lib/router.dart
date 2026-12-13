import 'package:auth/auth.dart';
import 'package:courses/courses.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:profile/profile.dart';
import 'package:shell/shell.dart';

GoRouter createRouter(Session session) {
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: session,
    redirect: (BuildContext context, GoRouterState state) {
      final bool signedIn = session.current != null;
      final String location = state.matchedLocation;
      final bool authRoute = location == '/login' || location == '/register';
      if (!signedIn && !authRoute) {
        return '/login';
      }
      if (signedIn && authRoute) {
        return '/courses';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) {
          return LoginPage(onRegister: () => context.go('/register'));
        },
      ),
      GoRoute(
        path: '/register',
        builder: (BuildContext context, GoRouterState state) {
          return RegisterPage(onSignIn: () => context.go('/login'));
        },
      ),
      ShellRoute(
        builder: (BuildContext context, GoRouterState state, Widget child) {
          final bool profile = state.uri.path.startsWith('/profile');
          return ShellScaffold(
            selectedIndex: profile ? 1 : 0,
            onSelect: (int index) {
              context.go(index == 0 ? '/courses' : '/profile');
            },
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/courses',
            builder: (BuildContext context, GoRouterState state) {
              return CoursesPage(onOpen: (String id) => context.push('/courses/$id'));
            },
            routes: [
              GoRoute(
                path: ':id',
                builder: (BuildContext context, GoRouterState state) {
                  final String id = state.pathParameters['id'] ?? '';
                  return CoursePage(courseId: id, onBack: () => context.pop());
                },
              ),
            ],
          ),
          GoRoute(
            path: '/profile',
            builder: (BuildContext context, GoRouterState state) {
              return const ProfilePage();
            },
          ),
        ],
      ),
    ],
  );
}
