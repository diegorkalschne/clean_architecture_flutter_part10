import '../../../domain/usecases/standings/get_standings_by_year_usecase.dart';
import '../store/league_standing_store.dart';

class LeagueStandingController {
  LeagueStandingController(
    this.getStandingsByYearUsecase,
    this.store,
  );

  final GetStandingsByYearUsecase getStandingsByYearUsecase;
  final LeagueStandingStore store;

  Future<void> getLeagueStandingByIdLeagueAndSeason(String idLeague, int year) async {
    store.setLoading(value: true);

    final result = await getStandingsByYearUsecase.execute(idLeague, year);

    result.fold(
      (err) {
        store.setHasError(value: true);
      },
      (standing) {
        store.setLeagueStanding(standing);
      },
    );

    store.setLoading(value: false);
  }
}
