import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/home/presentation/bloc/login_service_bloc/home_bloc.dart';
import 'features/home/presentation/bloc/login_service_bloc/home_state.dart';

class AppRoutes {
  static GoRouter router(BuildContext context) {
    final homeBloc = context.read<HomeBloc>();

    return GoRouter(
      initialLocation: '/',
      refreshListenable: GoRouterRefreshStream(homeBloc.stream),

      redirect: (context, state) {
        final authState = homeBloc.state;
        final isLogin = state.matchedLocation == '/login';

        if (authState is HomeAuthenticated && !isLogin) {
          return '/';
        }

        if (authState is HomeAuthenticated && isLogin) {
          return '/';
        }

        return null;
      },

      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomePage()),
        // GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
      ],
    );
  }
}

/// Simple Listenable wrapper around a Stream for use with GoRouter's refreshListenable.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
// ...existing code...