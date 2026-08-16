import '../../../domain/entities/team-stats/team_stats_entity.dart';

class TeamStatsModel {
  TeamStatsModel({
    required this.gamesPlayed,
    required this.goalsAgainst,
    required this.goalsFor,
    required this.goalDifference,
    required this.points,
    required this.wins,
    required this.draws,
    required this.losses,
    required this.position,
  });

  factory TeamStatsModel.fromEntity(TeamStatsEntity entity) {
    return TeamStatsModel(
      gamesPlayed: entity.gamesPlayed,
      goalsAgainst: entity.goalsAgainst,
      goalsFor: entity.goalsFor,
      goalDifference: entity.goalDifference,
      points: entity.points,
      wins: entity.wins,
      draws: entity.draws,
      losses: entity.losses,
      position: entity.position,
    );
  }

  factory TeamStatsModel.fromJson(List stats) {
    int extractStatValue(String name) {
      final stat = stats.firstWhere((e) => e['name'] == name);

      return stat['value'] as int;
    }

    return TeamStatsModel(
      gamesPlayed: extractStatValue('gamesPlayed'),
      goalsAgainst: extractStatValue('pointsAgainst'),
      goalsFor: extractStatValue('pointsFor'),
      goalDifference: extractStatValue('pointDifferential'),
      points: extractStatValue('points'),
      wins: extractStatValue('wins'),
      draws: extractStatValue('ties'),
      losses: extractStatValue('losses'),
      position: extractStatValue('rank'),
    );
  }

  final int gamesPlayed;
  final int goalsAgainst;
  final int goalsFor;
  final int goalDifference;
  final int points;
  final int wins;
  final int draws;
  final int losses;
  final int position;

  TeamStatsEntity toEntity() {
    return TeamStatsEntity(
      gamesPlayed: gamesPlayed,
      goalsAgainst: goalsAgainst,
      goalsFor: goalsFor,
      goalDifference: goalDifference,
      points: points,
      wins: wins,
      draws: draws,
      losses: losses,
      position: position,
    );
  }

  List toJson() {
    return [
      createStat('gamesPlayed', gamesPlayed),
      createStat('pointsAgainst', goalsAgainst),
      createStat('pointsFor', goalsFor),
      createStat('pointDifferential', goalDifference),
      createStat('points', points),
      createStat('wins', wins),
      createStat('ties', draws),
      createStat('losses', losses),
      createStat('rank', position),
    ];
  }

  Map createStat(String name, int value) {
    return {
      'name': name,
      'value': value,
    };
  }
}
