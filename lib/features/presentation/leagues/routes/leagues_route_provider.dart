import 'package:flutter/material.dart';

import '../../../../core/routes/iroute_provider.dart';
import '../../../../core/services/dependency-injection/service_locator.dart';
import '../controller/leagues_controller.dart';
import '../page/leagues_page.dart';
import '../store/leagues_store.dart';
import 'leagues_routes.dart';

class LeaguesRouteProvider implements IRouteProvider {
  @override
  Map<String, WidgetBuilder> getRoutes() {
    return {
      LeaguesRoutes.HOME_LEAGUES: (_) => LeaguesPage(
        controller: locator<LeaguesController>(),
        store: locator<LeaguesStore>(),
      ),
    };
  }
}
