import 'dart:convert';

import '../../../../../core/services/cache/cache_keys.dart';
import '../../../../../core/services/cache/icache_service.dart';
import '../../../model/league/league_model.dart';
import 'ileague_local_datasource.dart';

class LeagueLocalDatasourceImplementation implements ILeagueLocalDatasource {
  LeagueLocalDatasourceImplementation(this.cache);

  final ICacheService cache;

  @override
  Future<void> saveLeagues(List<LeagueModel> leagues) async {
    final rawLeagues = leagues.map((league) => league.toJson()).toList();

    await cache.saveString(
      key: CacheKeys.leagues,
      value: jsonEncode(rawLeagues),
      ttl: Duration(days: 1),
    );
  }

  @override
  Future<List<LeagueModel>> getLeagues() async {
    final rawResponse = await cache.getString(key: CacheKeys.leagues);

    if (rawResponse == null) return [];

    try {
      final decoded = jsonDecode(rawResponse) as List;

      return decoded.map((json) => LeagueModel.fromJson(json)).toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> deleteLeagues() async {
    await cache.remove(key: CacheKeys.leagues);
  }
}
