import '../../../../features/domain/usecases/standings/get_standings_by_year_usecase.dart';
import '../../../../features/presentation/league-standing/controller/league_standing_controller.dart';
import '../../../../features/presentation/league-standing/store/league_standing_store.dart';
import '../service_locator.dart';

void leagueStandingPageSetupServiceLocator() {
  locator.registerSingleton<LeagueStandingStore>(LeagueStandingStore());

  locator.registerSingleton<LeagueStandingController>(
    LeagueStandingController(
      locator<GetStandingsByYearUsecase>(),
      locator<LeagueStandingStore>(),
    ),
  );
}
