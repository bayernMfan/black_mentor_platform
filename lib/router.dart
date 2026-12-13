import 'package:assessments/assessments.dart';
import 'package:assistant/assistant.dart';
import 'package:auth/auth.dart';
import 'package:courses/courses.dart';
import 'package:goals/goals.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mentors/mentors.dart';
import 'package:mentorship/mentorship.dart';
import 'package:messages/messages.dart';
import 'package:profile/profile.dart';
import 'package:sessions/sessions.dart';
import 'package:shell/shell.dart';

const List<ShellTab> _tabs = [
  ShellTab(label: 'Курсы', icon: Icons.grid_view_rounded),
  ShellTab(label: 'Менторы', icon: Icons.people_outline),
  ShellTab(label: 'Ассистент', icon: Icons.auto_awesome_outlined),
  ShellTab(label: 'Профиль', icon: Icons.person_outline),
];

const List<String> _tabPaths = ['/courses', '/mentors', '/assistant', '/profile'];

int _shellIndex(String path) {
  if (path.startsWith('/assistant')) {
    return 2;
  }
  if (path.startsWith('/profile')) {
    return 3;
  }
  if (path.startsWith('/mentor') ||
      path.startsWith('/sessions') ||
      path.startsWith('/messages') ||
      path.startsWith('/goals')) {
    return 1;
  }
  return 0;
}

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
          return ShellScaffold(
            tabs: _tabs,
            selectedIndex: _shellIndex(state.uri.path),
            onSelect: (int index) => context.go(_tabPaths[index]),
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
                  return CoursePage(
                    courseId: id,
                    onBack: () => context.pop(),
                    onOpenQuiz: () => context.push('/courses/$id/quiz'),
                  );
                },
                routes: [
                  GoRoute(
                    path: 'quiz',
                    builder: (BuildContext context, GoRouterState state) {
                      return QuizPage(onBack: () => context.pop());
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/mentors',
            builder: (BuildContext context, GoRouterState state) {
              return MentorsPage(
                onOpen: (String id) => context.push('/mentors/$id'),
                onMessages: () => context.push('/messages/${CurrentPair.mentorId}'),
                onGoals: () => context.push('/goals'),
              );
            },
            routes: [
              GoRoute(
                path: ':id',
                builder: (BuildContext context, GoRouterState state) {
                  final String id = state.pathParameters['id'] ?? '';
                  return MentorPage(
                    mentorId: id,
                    onBack: () => context.pop(),
                    onSessions: () => context.push('/sessions'),
                    onMessages: () => context.push('/messages/$id'),
                    onGoals: () => context.push('/goals'),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: '/sessions',
            builder: (BuildContext context, GoRouterState state) {
              return SessionsPage(onBack: () => context.pop());
            },
          ),
          GoRoute(
            path: '/messages/:id',
            builder: (BuildContext context, GoRouterState state) {
              final String id = state.pathParameters['id'] ?? '';
              return MessagesPage(mentorId: id, onBack: () => context.pop());
            },
          ),
          GoRoute(
            path: '/goals',
            builder: (BuildContext context, GoRouterState state) {
              return GoalsPage(onBack: () => context.pop());
            },
          ),
          GoRoute(
            path: '/assistant',
            builder: (BuildContext context, GoRouterState state) {
              return const AssistantPage();
            },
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
