import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/router/routes.dart';

/// Configuración principal del router de la aplicación
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.onboarding,
  routes: AppRoutes.routes,
  errorBuilder: (context, state) {
    return const Placeholder(); // TODO: Error page
  },
);
