import 'package:flutter/material.dart';

import 'route_registry.dart';

class NavigatorRouteAdapter {
  NavigatorRouteAdapter(this._registry);

  final RouteRegistry _registry;

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final builder = _registry.getRoute(settings.name ?? '/');

    if (builder != null) {
      return MaterialPageRoute(
        builder: builder,
        settings: settings,
      );
    }

    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text('Rota não encontrada: ${settings.name}'),
        ),
      ),
      settings: settings,
    );
  }
}
