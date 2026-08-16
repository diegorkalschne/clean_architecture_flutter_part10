import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/mixins/exception_to_failure_mapper_mixin.dart';
import '../../../domain/entities/season/season_entity.dart';
import '../../../domain/repositories/seasons/iseason_repository.dart';
import '../../datasources/seasons/local/iseason_local_datasource.dart';
import '../../datasources/seasons/remote/iseason_remote_datasource.dart';
import '../../model/season/season_model.dart';

class SeasonRepositoryImplementation with ExceptionToFailureMapper implements ISeasonRepository {
  SeasonRepositoryImplementation(
    this.remoteDatasource,
    this.localDatasource,
  );

  final ISeasonRemoteDatasource remoteDatasource;
  final ISeasonLocalDatasource localDatasource;

  @override
  Future<Either<Failure, List<SeasonEntity>>> fetchSeasonsByLeague(String leagueId) async {
    try {
      // Verifica se há dados em cache
      final cachedSeasons = await localDatasource.getSeasonsByLeagueId(leagueId);
      if (cachedSeasons.isNotEmpty) {
        return Right(cachedSeasons.map((e) => e.toEntity()).toList());
      }

      // Busca os dados da API
      final seasons = await remoteDatasource.fetchSeasons(leagueId);

      final seasonsEntities = seasons.map((e) => e.toEntity()).toList();

      // Salva os dados em cache
      unawaited(saveSeasons(seasonsEntities, leagueId));

      return Right(seasonsEntities);
    } catch (err) {
      return Left(mapException(err));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSeasons(List<SeasonEntity> seasons, String leagueId) async {
    try {
      final seasonModels = seasons.map((e) => SeasonModel.fromEntity(e)).toList();

      await localDatasource.saveSeasons(seasonModels, leagueId: leagueId);

      return Right(unit);
    } catch (err) {
      return Left(mapException(err));
    }
  }
}
