import '../../../domain/usecases/seasons/get_seasons_by_idleague_usecase.dart';
import '../store/seasons_store.dart';

class SeasonsController {
  SeasonsController(
    this.getSeasonsByIdLeagueUsecase,
    this.seasonsStore,
  );

  final GetSeasonsByIdLeagueUsecase getSeasonsByIdLeagueUsecase;
  final SeasonsStore seasonsStore;

  Future<void> getSeasonsByIdLeague(String idLeague) async {
    seasonsStore.setLoading(value: true);

    final seasons = await getSeasonsByIdLeagueUsecase.execute(idLeague);

    seasons.fold(
      (err) {
        seasonsStore.setHasError(value: true);
      },
      (seasons) {
        seasonsStore.setSeasons(seasons);
      },
    );

    seasonsStore.setLoading(value: false);
  }
}
