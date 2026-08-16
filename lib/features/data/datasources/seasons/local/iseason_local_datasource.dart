import '../../../model/season/season_model.dart';

abstract class ISeasonLocalDatasource {
  Future<void> saveSeasons(List<SeasonModel> seasons, {required String leagueId});
  Future<List<SeasonModel>> getSeasonsByLeagueId(String leagueId);
  Future<void> deleteSeasonsByLeagueId(String leagueId);
}
