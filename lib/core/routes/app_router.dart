import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/discussion/domain/entities/question.dart';
import '../../features/discussion/presentation/pages/discussion_page.dart';
import '../../features/discussion/presentation/pages/question_detail_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/tips/domain/entities/tip.dart';
import '../../features/tips/presentation/pages/tip_detail_page.dart';
import '../../features/tips/presentation/pages/tips_page.dart';
import '../../features/weather/presentation/pages/weather_page.dart';
import '../widgets/main_shell.dart';
import '../widgets/placeholder_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),

    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
              routes: [
                GoRoute(
                  path: 'weather',
                  builder: (context, state) => const WeatherPage(),
                ),
                GoRoute(
                  path: 'tips',
                  builder: (context, state) => const TipsPage(),
                  routes: [
                    GoRoute(
                      path: 'detail',
                      builder: (context, state) =>
                          TipDetailPage(tip: state.extra as Tip?),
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
              path: '/discussion',
              builder: (context, state) => const DiscussionPage(),
              routes: [
                GoRoute(
                  path: 'detail',
                  builder: (context, state) =>
                      QuestionDetailPage(question: state.extra as Question?),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => const PlaceholderPage(
    title: 'Tidak ditemukan',
    message: 'Halaman tidak ditemukan.',
    links: {'Splash': '/splash'},
  ),
);
