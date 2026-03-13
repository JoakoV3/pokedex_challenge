import 'package:go_router/go_router.dart';
import 'package:pokedex_app/ui/home/home_page.dart';
import 'package:pokedex_app/ui/onboarding/onboarding_page.dart';

/// Clase que contiene todas las rutas de la aplicación
///
/// (No manejamos autenticación por lo que no hay rutas protegidas)
class AppRoutes {
  // Nombres de las rutas
  static const String home = '/';
  static const String onboarding = '/onboarding';
  static const String pokemonDetail = '/pokemon/:id';
  static String pokemonDetailPath({required int id}) => '/pokemon/$id';

  // Definición de todas las rutas
  static List<RouteBase> routes = [
    GoRoute(
      path: home,
      name: 'home',
      builder: (context, _) => const HomePage(),
    ),
    GoRoute(
      path: onboarding,
      name: 'onboarding',
      builder: (context, _) => const OnboardingPage(),
    ),
    // GoRoute(
    //   path: pokemonDetail,
    //   name: 'pokemonDetail',
    //   builder: (context, state) {
    //     final id = int.parse(state.pathParameters['id'] ?? '0');
    //     return const Placeholder();
    //   },
    // ),
  ];
}
