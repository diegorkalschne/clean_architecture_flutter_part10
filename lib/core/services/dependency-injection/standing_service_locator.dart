import '../../../features/data/datasources/standings/local/istanding_local_datasource.dart';
import '../../../features/data/datasources/standings/local/standing_local_datasource_implementation.dart';
import '../../../features/data/datasources/standings/remote/istanding_remote_datasource.dart';
import '../../../features/data/datasources/standings/remote/standing_remote_datasource_implementation.dart';
import '../../../features/data/repositories/standings/standing_repository_implementation.dart';
import '../../../features/domain/repositories/standings/istanding_repository.dart';
import '../../../features/domain/usecases/standings/get_standings_by_year_usecase.dart';
import '../../network/ihttp_client.dart';
import '../cache/icache_service.dart';
import 'service_locator.dart';

void standingSetupServiceLocator() {
  // --- Data Layer ---
  locator.registerSingleton<IStandingRemoteDatasource>(
    StandingRemoteDatasourceImplementation(locator<IHttpClient>()),
  );
  locator.registerSingleton<IStandingLocalDatasource>(
    StandingLocalDatasourceImplementation(locator<ICacheService>()),
  );
  locator.registerSingleton<IStandingRepository>(
    StandingRepositoryImplementation(
      locator<IStandingRemoteDatasource>(),
      locator<IStandingLocalDatasource>(),
    ),
  );

  // --- Domain Layer ---
  locator.registerSingleton<GetStandingsByYearUsecase>(
    GetStandingsByYearUsecase(locator<IStandingRepository>()),
  );
}
