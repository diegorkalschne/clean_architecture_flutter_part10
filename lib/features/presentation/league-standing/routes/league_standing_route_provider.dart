import 'package:flutter/material.dart';

import '../../../../core/routes/iroute_provider.dart';
import '../../../../core/services/dependency-injection/service_locator.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../../../domain/entities/season/season_entity.dart';
import '../controller/league_standing_controller.dart';
import '../page/league_standing_page.dart';
import '../store/league_standing_store.dart';
import 'league_standing_routes.dart';

class LeagueStandingRouteProvider implements IRouteProvider {
  @override
  Map<String, WidgetBuilder> getRoutes() {
    return {
      LeagueStandingRoutes.LEAGUE_STANDINGS: (context) {
        final args = ModalRoute.of(context)?.settings.arguments as Map;

        final league = args['league'] as LeagueEntity;
        final season = args['season'] as SeasonEntity;

        return LeagueStandingPage(
          controller: locator<LeagueStandingController>(),
          store: locator<LeagueStandingStore>(),
          league: league,
          season: season,
        );
      },
    };
  }
}
