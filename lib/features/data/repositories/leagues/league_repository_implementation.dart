import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/mixins/exception_to_failure_mapper_mixin.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../../../domain/repositories/leagues/ileague_repository.dart';
import '../../datasources/leagues/local/ileague_local_datasource.dart';
import '../../datasources/leagues/remote/ileague_remote_datasource.dart';
import '../../model/league/league_model.dart';

class LeagueRepositoryImplementation with ExceptionToFailureMapper implements ILeagueRepository {
  LeagueRepositoryImplementation(
    this.remoteDataSource,
    this.localDataSource,
  );

  final ILeagueRemoteDataSource remoteDataSource;
  final ILeagueLocalDatasource localDataSource;

  @override
  Future<Either<Failure, List<LeagueEntity>>> fetchLeagues() async {
    try {
      // Verifica se há dados em cache
      final cachedLeagues = await localDataSource.getLeagues();
      if (cachedLeagues.isNotEmpty) {
        return Right(cachedLeagues.map((e) => e.toEntity()).toList());
      }

      // Busca os dados da API
      final leagues = await remoteDataSource.fetchLeagues();

      final leaguesEntities = leagues.map((e) => e.toEntity()).toList();

      // Salva os dados em cache
      unawaited(saveLeagues(leaguesEntities));

      return Right(leaguesEntities);
    } catch (err) {
      return Left(mapException(err));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveLeagues(List<LeagueEntity> leagues) async {
    try {
      final leagueModels = leagues.map((e) => LeagueModel.fromEntity(e)).toList();

      await localDataSource.saveLeagues(leagueModels);

      return Right(unit);
    } catch (err) {
      return Left(mapException(err));
    }
  }
}
