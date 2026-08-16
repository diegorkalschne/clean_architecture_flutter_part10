import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/mixins/exception_to_failure_mapper_mixin.dart';
import '../../../domain/entities/standing/standing_entity.dart';
import '../../../domain/repositories/standings/istanding_repository.dart';
import '../../datasources/standings/local/istanding_local_datasource.dart';
import '../../datasources/standings/remote/istanding_remote_datasource.dart';
import '../../model/standing/standing_model.dart';

class StandingRepositoryImplementation with ExceptionToFailureMapper implements IStandingRepository {
  StandingRepositoryImplementation(
    this.remoteDatasource,
    this.localDatasource,
  );

  final IStandingRemoteDatasource remoteDatasource;
  final IStandingLocalDatasource localDatasource;

  @override
  Future<Either<Failure, StandingEntity>> fetchStandingsBySeason(String leagueId, int seasonYear) async {
    try {
      // Verifica se há dados em cache
      final cachedStanding = await localDatasource.getStandingsByLeagueIdAndSeasonYear(leagueId, seasonYear);
      if (cachedStanding != null) {
        return Right(cachedStanding.toEntity());
      }

      // Busca os dados da API
      final standing = await remoteDatasource.fetchStandingsBySeason(leagueId, seasonYear);

      final standingEntity = standing.toEntity();

      // Salva os dados em cache
      unawaited(saveStanding(standingEntity, leagueId, seasonYear));

      return Right(standingEntity);
    } catch (err) {
      return Left(mapException(err));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveStanding(StandingEntity standing, String leagueId, int seasonYear) async {
    try {
      final standingModel = StandingModel.fromEntity(standing);

      await localDatasource.saveStanding(standingModel, leagueId: leagueId, seasonYear: seasonYear);

      return Right(unit);
    } catch (err) {
      return Left(mapException(err));
    }
  }
}
