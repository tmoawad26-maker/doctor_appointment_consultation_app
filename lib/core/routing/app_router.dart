import 'package:doctor_appointment_consultation_app/core/routing/routes.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/screens/login_screen.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:doctor_appointment_consultation_app/features/main/presentation/screens/main_layout.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/screens/home_screen.dart';
import 'package:doctor_appointment_consultation_app/features/main/presentation/widgets/main_tab_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final _router = GoRouter(
    routes: [
      GoRoute(path: Routes.login, builder: (context, state) => LoginScreen()),
      GoRoute(
        path: Routes.signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: Routes.mainLayout,
        redirect: (context, state) => Routes.home,
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainLayout(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.appointments,
                builder: (context, state) => const HourTabScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.messages,
                builder: (context, state) => const MessageTabScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.profile,
                builder: (context, state) => const ProfileTabScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  static GoRouter get createRouter => _router;
}
