import 'package:auth/auth.dart';
import 'package:courses/courses.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mentors/mentors.dart';
import 'package:mentorship/mentorship.dart';
import 'package:messages/messages.dart';
import 'package:profile/profile.dart';
import 'package:sessions/sessions.dart';
import 'package:shell/shell.dart';

const List<ShellTab> _tabs = [
  ShellTab(label: 'Путь', icon: Icons.route_outlined),
  ShellTab(label: 'Материалы', icon: Icons.menu_book_outlined),
  ShellTab(label: 'Чаты', icon: Icons.chat_bubble_outline),
  ShellTab(label: 'Менторы', icon: Icons.people_outline),
  ShellTab(label: 'Профиль', icon: Icons.person_outline),
];

const List<String> _tabPaths = [
  '/path',
  '/materials',
  '/chats',
  '/mentors',
  '/profile',
];

int _shellIndex(String path) {
  if (path.startsWith('/profile')) {
    return 4;
  }
  if (path.startsWith('/mentor') || path.startsWith('/sessions')) {
    return 3;
  }
  if (path.startsWith('/messages') || path.startsWith('/chats')) {
    return 2;
  }
  if (path.startsWith('/materials')) {
    return 1;
  }
  return 0;
}

CustomTransitionPage<void> _page(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    transitionsBuilder:
        (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondary,
          Widget child,
        ) {
          final Animation<double> curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.05, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
  );
}

String _email(Session session) => session.current?.email ?? '';

String _leadLine() {
  final Mentor? lead = mentorById(CurrentPair.mentorId);
  final MentorSession? next = nextSessionFor(CurrentPair.mentorId);
  final String when = next?.when ?? 'встреча не назначена';
  return '${lead?.name ?? 'Ведущий ментор'} · $when';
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
        return '/path';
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
            path: '/path',
            builder: (BuildContext context, GoRouterState state) {
              return PathPage(
                email: _email(session),
                leadLine: _leadLine(),
                onLead: () => context.push('/mentors/${CurrentPair.mentorId}'),
                onOpenCourse: (String id) => context.push('/path/$id'),
                onOpenStage: (String courseId, String stageId) {
                  context.push('/path/$courseId/$stageId');
                },
              );
            },
            routes: [
              GoRoute(
                path: ':courseId',
                builder: (BuildContext context, GoRouterState state) {
                  final String id = state.pathParameters['courseId'] ?? '';
                  final Course? course = courseById(id);
                  final Mentor? curator = mentorById(course?.curatorId ?? '');
                  return CoursePage(
                    email: _email(session),
                    courseId: id,
                    curatorName: curator?.name ?? '',
                    onBack: () => context.pop(),
                    onCurator: () {
                      final String curatorId = course?.curatorId ?? '';
                      if (curatorId.isEmpty) {
                        return;
                      }
                      context.push('/mentors/$curatorId');
                    },
                    onOpenStage: (String stageId) =>
                        context.push('/path/$id/$stageId'),
                  );
                },
                routes: [
                  GoRoute(
                    path: ':stageId',
                    builder: (BuildContext context, GoRouterState state) {
                      final String courseId =
                          state.pathParameters['courseId'] ?? '';
                      final String stageId =
                          state.pathParameters['stageId'] ?? '';
                      return StagePage(
                        email: _email(session),
                        courseId: courseId,
                        stageId: stageId,
                        leadMentorId: CurrentPair.mentorId,
                        onBack: () => context.pop(),
                        onOpenStage: (String nextId) {
                          context.push('/path/$courseId/$nextId');
                        },
                        onMeetLead: () => context.push('/sessions'),
                        onClosed: (StageClose close) {
                          if (close.curatorId == CurrentPair.mentorId) {
                            return;
                          }
                          final Inbox inbox = InboxScope.of(context);
                          final String email = _email(session);
                          if (close.studentText.isNotEmpty) {
                            inbox.append(
                              email,
                              close.curatorId,
                              ChatLine(
                                fromMentor: false,
                                text: close.studentText,
                              ),
                            );
                          }
                          inbox.append(
                            email,
                            close.curatorId,
                            ChatLine(
                              fromMentor: true,
                              text: close.curatorReply,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/materials',
            builder: (BuildContext context, GoRouterState state) {
              return MaterialsPage(
                onOpenCourse: (String id) => context.push('/materials/$id'),
              );
            },
            routes: [
              GoRoute(
                path: ':courseId',
                builder: (BuildContext context, GoRouterState state) {
                  final String id = state.pathParameters['courseId'] ?? '';
                  return CourseMaterialsPage(
                    courseId: id,
                    onBack: () => context.pop(),
                    onOpenStage: (String stageId) {
                      context.push('/materials/$id/$stageId');
                    },
                  );
                },
                routes: [
                  GoRoute(
                    path: ':stageId',
                    builder: (BuildContext context, GoRouterState state) {
                      final String courseId =
                          state.pathParameters['courseId'] ?? '';
                      final String stageId =
                          state.pathParameters['stageId'] ?? '';
                      return StageMaterialPage(
                        courseId: courseId,
                        stageId: stageId,
                        onBack: () => context.pop(),
                        onOpenStage: () {
                          context.push('/path/$courseId/$stageId');
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/chats',
            pageBuilder: (BuildContext context, GoRouterState state) {
              return _page(
                state,
                ChatsPage(
                  email: _email(session),
                  onOpen: (String id) => context.push('/messages/$id'),
                ),
              );
            },
          ),
          GoRoute(
            path: '/mentors',
            pageBuilder: (BuildContext context, GoRouterState state) {
              return _page(
                state,
                MentorsPage(
                  onOpen: (String id) => context.push('/mentors/$id'),
                ),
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
              return MessagesPage(
                email: _email(session),
                mentorId: id,
                onBack: () => context.pop(),
              );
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
