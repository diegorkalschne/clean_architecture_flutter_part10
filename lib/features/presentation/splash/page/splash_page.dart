import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../leagues/routes/leagues_routes.dart';
import '../controller/splash_controller.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    required this.controller,
    super.key,
  });

  final SplashController controller;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late final SplashController controller;

  @override
  void initState() {
    super.initState();

    controller = widget.controller;

    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.onInit().then((_) {
        if (mounted) {
          Navigator.of(context).pushNamedAndRemoveUntil(LeaguesRoutes.HOME_LEAGUES, (_) => false);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: Icon(
          Icons.sports_soccer,
          size: 64,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
