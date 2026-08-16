import '../../../model/standing/standing_model.dart';

abstract class IStandingLocalDatasource {
  Future<void> saveStanding(StandingModel standing, {required String leagueId, required int seasonYear});
  Future<StandingModel?> getStandingsByLeagueIdAndSeasonYear(String leagueId, int seasonYear);
  Future<void> deleteStandingsByLeagueIdAndSeasonYear(String leagueId, int seasonYear);
}
