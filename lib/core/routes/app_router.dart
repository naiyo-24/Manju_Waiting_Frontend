import 'package:go_router/go_router.dart';
import '../../screens/outdoor/outdoor_screen.dart';

/// Centralized application router using GoRouter.
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'outdoor',
        builder: (context, state) => const OutdoorScreen(),
      ),
    ],
  );
}
