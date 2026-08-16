import '../../../features/data/datasources/leagues/local/ileague_local_datasource.dart';
import '../../../features/data/datasources/leagues/local/league_local_datasource_implementation.dart';
import '../../../features/data/datasources/leagues/remote/ileague_remote_datasource.dart';
import '../../../features/data/datasources/leagues/remote/league_remote_datasource_implementation.dart';
import '../../../features/data/repositories/leagues/league_repository_implementation.dart';
import '../../../features/domain/repositories/leagues/ileague_repository.dart';
import '../../../features/domain/usecases/leagues/get_leagues_usecase.dart';
import '../../network/ihttp_client.dart';
import '../cache/icache_service.dart';
import 'service_locator.dart';

void leagueSetupServiceLocator() {
  // --- Data Layer ---
  locator.registerSingleton<ILeagueRemoteDataSource>(
    LeagueRemoteDatasourceImplementation(locator<IHttpClient>()),
  );
  locator.registerSingleton<ILeagueLocalDatasource>(
    LeagueLocalDatasourceImplementation(locator<ICacheService>()),
  );
  locator.registerSingleton<ILeagueRepository>(
    LeagueRepositoryImplementation(
      locator<ILeagueRemoteDataSource>(),
      locator<ILeagueLocalDatasource>(),
    ),
  );

  // --- Domain Layer ---
  locator.registerSingleton<GetLeaguesUsecase>(
    GetLeaguesUsecase(locator<ILeagueRepository>()),
  );
}
