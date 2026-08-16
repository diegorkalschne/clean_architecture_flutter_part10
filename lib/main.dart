import 'package:flutter/material.dart';

import 'core/routes/navigator_route_adapter.dart';
import 'core/routes/route_registry_factory.dart';
import 'core/services/dependency-injection/service_locator.dart';
import 'core/themes/main_theme.dart';
import 'features/presentation/splash/routes/splash_routes.dart';

void main() async {
  setupServiceLocator();

  runApp(const FootballApp());
}

class FootballApp extends StatelessWidget {
  const FootballApp({super.key});

  @override
  Widget build(BuildContext context) {
    final routeRegistry = RouteRegistryFactory.create();
    final routeAdapter = NavigatorRouteAdapter(routeRegistry);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Football App',
      theme: MainTheme.theme,
      initialRoute: SplashRoutes.SPLASH,
      onGenerateRoute: routeAdapter.onGenerateRoute,
    );
  }
}
