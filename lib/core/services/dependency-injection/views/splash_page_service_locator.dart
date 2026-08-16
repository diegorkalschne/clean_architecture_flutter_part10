import '../../../../features/presentation/splash/controller/splash_controller.dart';
import '../service_locator.dart';

void splashPageSetupServiceLocator() {
  locator.registerSingleton<SplashController>(
    SplashController(),
  );
}
