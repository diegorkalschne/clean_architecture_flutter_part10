import '../../../features/data/datasources/seasons/local/iseason_local_datasource.dart';
import '../../../features/data/datasources/seasons/local/season_local_datasource_implementation.dart';
import '../../../features/data/datasources/seasons/remote/iseason_remote_datasource.dart';
import '../../../features/data/datasources/seasons/remote/season_remote_datasource_implementation.dart';
import '../../../features/data/repositories/seasons/season_repository_implementation.dart';
import '../../../features/domain/repositories/seasons/iseason_repository.dart';
import '../../../features/domain/usecases/seasons/get_seasons_by_idleague_usecase.dart';
import '../../network/ihttp_client.dart';
import '../cache/icache_service.dart';
import 'service_locator.dart';

void seasonSetupServiceLocator() {
  // --- Data Layer ---
  locator.registerSingleton<ISeasonRemoteDatasource>(
    SeasonRemoteDatasourceImplementation(locator<IHttpClient>()),
  );
  locator.registerSingleton<ISeasonLocalDatasource>(
    SeasonLocalDatasourceImplementation(locator<ICacheService>()),
  );
  locator.registerSingleton<ISeasonRepository>(
    SeasonRepositoryImplementation(
      locator<ISeasonRemoteDatasource>(),
      locator<ISeasonLocalDatasource>(),
    ),
  );

  // --- Domain Layer ---
  locator.registerSingleton<GetSeasonsByIdLeagueUsecase>(
    GetSeasonsByIdLeagueUsecase(locator<ISeasonRepository>()),
  );
}
