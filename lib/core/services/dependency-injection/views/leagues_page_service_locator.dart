import '../../../../features/domain/usecases/leagues/get_leagues_usecase.dart';
import '../../../../features/presentation/leagues/controller/leagues_controller.dart';
import '../../../../features/presentation/leagues/store/leagues_store.dart';
import '../service_locator.dart';

void leaguesPageSetupServiceLocator() {
  locator.registerSingleton<LeaguesStore>(LeaguesStore());

  locator.registerSingleton<LeaguesController>(
    LeaguesController(
      locator<GetLeaguesUsecase>(),
      locator<LeaguesStore>(),
    ),
  );
}
