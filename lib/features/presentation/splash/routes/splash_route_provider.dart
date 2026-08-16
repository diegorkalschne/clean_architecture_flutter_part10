import 'package:flutter/material.dart';

import '../../../../core/routes/iroute_provider.dart';
import '../../../../core/services/dependency-injection/service_locator.dart';
import '../controller/splash_controller.dart';
import '../page/splash_page.dart';
import 'splash_routes.dart';

class SplashRouteProvider implements IRouteProvider {
  @override
  Map<String, WidgetBuilder> getRoutes() {
    return {
      SplashRoutes.SPLASH: (_) => SplashPage(
        controller: locator<SplashController>(),
      ),
    };
  }
}
