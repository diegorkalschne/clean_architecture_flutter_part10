import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../../../core/widgets/appbar/cs_appbar.dart';
import '../../../../core/widgets/progress-indicator/cs_loading_indicator.dart';
import '../../../../core/widgets/view-data/error_data_widget.dart';
import '../../../../core/widgets/view-data/no_data_widget.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../../../domain/entities/season/season_entity.dart';
import '../controller/league_standing_controller.dart';
import '../store/league_standing_store.dart';
import '../widgets/standing_table.dart';

class LeagueStandingPage extends StatefulWidget {
  const LeagueStandingPage({
    required this.controller,
    required this.store,
    required this.league,
    required this.season,
    super.key,
  });

  final LeagueStandingController controller;
  final LeagueStandingStore store;
  final LeagueEntity league;
  final SeasonEntity season;

  @override
  State<LeagueStandingPage> createState() => _LeagueStandingPageState();
}

class _LeagueStandingPageState extends State<LeagueStandingPage> {
  late final LeagueStandingController controller;
  late final LeagueStandingStore store;

  late final LeagueEntity league;
  late final SeasonEntity season;

  @override
  void initState() {
    super.initState();

    controller = widget.controller;
    store = widget.store;

    league = widget.league;
    season = widget.season;

    fetchLeagueStanding();
  }

  @override
  void dispose() {
    super.dispose();

    store.dispose();
  }

  void fetchLeagueStanding() {
    controller.getLeagueStandingByIdLeagueAndSeason(league.id, season.year);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CsAppbar(title: 'Classificação'),
      body: Observer(
        builder: (_) {
          if (store.loading) {
            return const CsLoadingIndicator();
          }

          if (store.hasError) {
            return const ErrorDataWidget();
          }

          if (store.standing == null) {
            return const NoDataWidget();
          }

          return StandingTable(standing: store.standing!);
        },
      ),
    );
  }
}
