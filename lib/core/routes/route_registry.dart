import 'package:flutter/material.dart';

import 'iroute_provider.dart';

/// Registry centralizado que coleta e gerencia rotas de diferentes features.
class RouteRegistry {
  RouteRegistry._internal();

  factory RouteRegistry() {
    return _instance;
  }

  static final RouteRegistry _instance = RouteRegistry._internal();
  final Map<String, WidgetBuilder> _routes = {};

  /// Registra um provider de rotas.
  void register(IRouteProvider provider) {
    final routes = provider.getRoutes();
    _routes.addAll(routes);
  }

  /// Retorna todas as rotas registradas
  Map<String, WidgetBuilder> getRoutes() => {..._routes};

  /// Retorna o builder para uma rota específica. Ou null, se não encontrada
  WidgetBuilder? getRoute(String name) => _routes[name];

  /// Verifica se uma rota existe
  bool hasRoute(String name) => _routes.containsKey(name);

  /// Limpa todas as rotas registradas
  void clear() => _routes.clear();
}
