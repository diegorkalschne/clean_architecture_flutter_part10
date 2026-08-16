import '../../../domain/entities/standing-entry/standing_entry_entity.dart';
import '../team-stats/team_stats_model.dart';
import '../team/team_model.dart';

class StandingEntryModel {
  StandingEntryModel({
    required this.team,
    required this.stats,
  });

  factory StandingEntryModel.fromEntity(StandingEntryEntity entity) {
    return StandingEntryModel(
      team: TeamModel.fromEntity(entity.team),
      stats: TeamStatsModel.fromEntity(entity.stats),
    );
  }

  factory StandingEntryModel.fromJson(Map json) {
    return StandingEntryModel(
      team: TeamModel.fromJson(json['team']),
      stats: TeamStatsModel.fromJson(json['stats']),
    );
  }

  final TeamModel team;
  final TeamStatsModel stats;

  StandingEntryEntity toEntity() {
    return StandingEntryEntity(
      team: team.toEntity(),
      stats: stats.toEntity(),
    );
  }

  Map toJson() {
    return {
      'team': team.toJson(),
      'stats': stats.toJson(),
    };
  }
}
