import '../../../model/league/league_model.dart';

abstract class ILeagueLocalDatasource {
  Future<void> saveLeagues(List<LeagueModel> leagues);
  Future<List<LeagueModel>> getLeagues();
  Future<void> deleteLeagues();
}
