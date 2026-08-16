import '../../features/presentation/league-standing/routes/league_standing_route_provider.dart';
import '../../features/presentation/leagues/routes/leagues_route_provider.dart';
import '../../features/presentation/seasons/routes/seasons_route_provider.dart';
import '../../features/presentation/splash/routes/splash_route_provider.dart';
import 'route_registry.dart';

/// Factory para inicializar e retornar a RouteRegistry com todos os providers registrados.
class RouteRegistryFactory {
  static RouteRegistry create() {
    final registry = RouteRegistry();

    _registerProviders(registry);

    return registry;
  }

  static void _registerProviders(RouteRegistry registry) {
    registry.register(SplashRouteProvider());
    registry.register(LeaguesRouteProvider());
    registry.register(SeasonsRouteProvider());
    registry.register(LeagueStandingRouteProvider());
  }
}
