import '../../../../features/domain/usecases/seasons/get_seasons_by_idleague_usecase.dart';
import '../../../../features/presentation/seasons/controller/seasons_controller.dart';
import '../../../../features/presentation/seasons/store/seasons_store.dart';
import '../service_locator.dart';

void seasonsPageSetupServiceLocator() {
  locator.registerSingleton<SeasonsStore>(SeasonsStore());

  locator.registerSingleton<SeasonsController>(
    SeasonsController(
      locator<GetSeasonsByIdLeagueUsecase>(),
      locator<SeasonsStore>(),
    ),
  );
}
