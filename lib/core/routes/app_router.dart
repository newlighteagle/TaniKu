import '../widgets/main_shell.dart';

import 'package:go_router/go_router.dart';

import '../widgets/placeholder_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const PlaceholderPage(
        title: 'Splash',
        links: {'Onboarding': '/onboarding'},
      ),
    ),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const PlaceholderPage(
        title: 'Onboarding',
        links: {'Login': '/login', 'Register': '/register'},
      ),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => const PlaceholderPage(
        title: 'Login',
        links: {'Register': '/register', 'Beranda': '/home'},
      ),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const PlaceholderPage(
        title: 'Register',
        links: {'Login': '/login', 'Beranda': '/home'},
      ),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) =>
                  const PlaceholderPage(title: 'Beranda'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/discussion',
              builder: (context, state) =>
                  const PlaceholderPage(title: 'Diskusi'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const PlaceholderPage(
                title: 'Profil',
                links: {'Login': '/login'},
              ),
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => const PlaceholderPage(
    title: 'Tidak ditemukan',
    links: {'Splash': '/splash'},
  ),
);
