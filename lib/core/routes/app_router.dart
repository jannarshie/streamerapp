
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/features/movies/presentation/screens/home_screen.dart';
import 'package:myapp/features/movies/presentation/screens/movie_detail_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const HomeScreen();
        },
        routes: <RouteBase>[
          GoRoute(
            path: 'movie/:id',
            builder: (BuildContext context, GoRouterState state) {
              final String id = state.pathParameters['id']!;
              return MovieDetailScreen(movieId: id);
            },
          ),
        ],
      ),
    ],
  );
}
