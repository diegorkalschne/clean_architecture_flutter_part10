import 'package:flutter/material.dart';

import '../../../../core/routes/iroute_provider.dart';
import '../../../../core/services/dependency-injection/service_locator.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../controller/seasons_controller.dart';
import '../page/season_page.dart';
import '../store/seasons_store.dart';
import 'seasons_routes.dart';

class SeasonsRouteProvider implements IRouteProvider {
  @override
  Map<String, WidgetBuilder> getRoutes() {
    return {
      SeasonsRoutes.LEAGUE_SEASONS: (context) {
        final league = ModalRoute.of(context)?.settings.arguments as LeagueEntity;
        return SeasonPage(
          controller: locator<SeasonsController>(),
          store: locator<SeasonsStore>(),
          league: league,
        );
      },
    };
  }
}
