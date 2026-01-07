import 'package:go_router/go_router.dart';
import 'features/home/presentation/pages/home_page.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),

      // Future routes
      // GoRoute(
      //   path: '/doctors',
      //   builder: (context, state) => const DoctorsPage(),
      // ),
    ],
  );
}
