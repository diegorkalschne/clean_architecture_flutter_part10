class CacheKeys {
  static const String leagues = 'leagues';

  static String seasonsByLeague(String leagueId) => 'seasons_$leagueId';

  static String standingsByLeagueAndSeason(String leagueId, int seasonYear) => 'standings_${leagueId}_$seasonYear';
}
