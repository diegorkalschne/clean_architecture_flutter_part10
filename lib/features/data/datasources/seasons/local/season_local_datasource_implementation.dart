import 'dart:convert';

import '../../../../../core/services/cache/cache_keys.dart';
import '../../../../../core/services/cache/icache_service.dart';
import '../../../model/season/season_model.dart';
import 'iseason_local_datasource.dart';

class SeasonLocalDatasourceImplementation implements ISeasonLocalDatasource {
  SeasonLocalDatasourceImplementation(this.cache);

  final ICacheService cache;

  @override
  Future<void> saveSeasons(List<SeasonModel> seasons, {required String leagueId}) async {
    final rawSeasons = seasons.map((season) => season.toJson()).toList();

    await cache.saveString(
      key: CacheKeys.seasonsByLeague(leagueId),
      value: jsonEncode(rawSeasons),
      ttl: const Duration(days: 1),
    );
  }

  @override
  Future<List<SeasonModel>> getSeasonsByLeagueId(String leagueId) async {
    final rawResponse = await cache.getString(key: CacheKeys.seasonsByLeague(leagueId));

    if (rawResponse == null) return [];

    try {
      final decoded = jsonDecode(rawResponse) as List;

      return decoded.map((json) => SeasonModel.fromJson(json)).toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> deleteSeasonsByLeagueId(String leagueId) async {
    await cache.remove(key: CacheKeys.seasonsByLeague(leagueId));
  }
}
