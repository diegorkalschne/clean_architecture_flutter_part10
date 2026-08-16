import 'dart:convert';

import '../../../../../core/services/cache/cache_keys.dart';
import '../../../../../core/services/cache/icache_service.dart';
import '../../../model/standing/standing_model.dart';
import 'istanding_local_datasource.dart';

class StandingLocalDatasourceImplementation implements IStandingLocalDatasource {
  StandingLocalDatasourceImplementation(this.cache);

  final ICacheService cache;

  @override
  Future<void> saveStanding(
    StandingModel standing, {
    required String leagueId,
    required int seasonYear,
  }) async {
    await cache.saveString(
      key: CacheKeys.standingsByLeagueAndSeason(leagueId, seasonYear),
      value: jsonEncode(standing.toJson()),
      ttl: const Duration(hours: 12),
    );
  }

  @override
  Future<StandingModel?> getStandingsByLeagueIdAndSeasonYear(String leagueId, int seasonYear) async {
    final rawResponse = await cache.getString(
      key: CacheKeys.standingsByLeagueAndSeason(leagueId, seasonYear),
    );

    if (rawResponse == null) return null;

    try {
      final decoded = jsonDecode(rawResponse) as Map;

      return StandingModel.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> deleteStandingsByLeagueIdAndSeasonYear(String leagueId, int seasonYear) async {
    await cache.remove(key: CacheKeys.standingsByLeagueAndSeason(leagueId, seasonYear));
  }
}
