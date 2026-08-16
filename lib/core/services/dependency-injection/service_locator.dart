import 'package:dio/dio.dart';

import '../../network/dio_client.dart';
import '../../network/ihttp_client.dart';
import '../../network/interceptors/dio_error_interceptor.dart';
import '../cache/icache_service.dart';
import '../cache/shared_preferences_cache_service.dart';
import 'league_service_locator.dart';
import 'season_service_locator.dart';
import 'standing_service_locator.dart';
import 'views/league_standing_page_service_locator.dart';
import 'views/leagues_page_service_locator.dart';
import 'views/seasons_page_service_locator.dart';
import 'views/splash_page_service_locator.dart';

final locator = Locator();

void setupServiceLocator() {
  // --- Http Client ---
  locator.registerSingleton<IHttpClient>(
    DioClient(
      Dio(),
      DioErrorInterceptor(),
    ),
  );

  // --- Cache ---
  locator.registerSingleton<ICacheService>(SharedPreferencesCacheService());

  // --- Setups ---
  leagueSetupServiceLocator();
  seasonSetupServiceLocator();
  standingSetupServiceLocator();

  // --- Views ---
  splashPageSetupServiceLocator();
  leaguesPageSetupServiceLocator();
  seasonsPageSetupServiceLocator();
  leagueStandingPageSetupServiceLocator();
}

/// Reseta stores registradas no service locator
void manageLogout() {
  // Remove todas as instâncias registradas
  locator.resetInstances();

  // Registra novamente todas as dependências
  setupServiceLocator();
}

class Locator {
  final Map<String, dynamic> _instances = {};

  final Map<String, Function> _factories = {};

  String _getKey<T>({String? name}) {
    return '$T${name ?? ''}';
  }

  T call<T>({String? name}) {
    return get<T>(name: name);
  }

  T get<T>({String? name}) {
    final key = _getKey<T>(name: name);

    if (_instances.containsKey(key)) {
      return _instances[key];
    }

    if (_factories.containsKey(key)) {
      final instance = _factories[key]!();
      _instances[key] = instance;
      return instance;
    }

    throw Exception('Tipo $T não está registrado');
  }

  void registerSingleton<T>(T instance, {String? name}) {
    final key = _getKey<T>(name: name);

    _instances[key] = instance;
  }

  void registerLazySingleton<T>(T Function() factory, {String? name}) {
    final key = _getKey<T>(name: name);

    _factories[key] = factory;
  }

  void unregister<T>({String? name}) {
    final key = _getKey<T>(name: name);

    _instances.remove(key);
  }

  bool isRegistered<T>({String? name}) {
    final key = _getKey<T>(name: name);

    return _instances.containsKey(key);
  }

  void resetInstances() {
    _instances.clear();
    _factories.clear();
  }
}
