import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../../../core/widgets/appbar/cs_appbar.dart';
import '../../../../core/widgets/progress-indicator/cs_loading_indicator.dart';
import '../../../../core/widgets/view-data/error_data_widget.dart';
import '../../../../core/widgets/view-data/no_data_widget.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../../../domain/entities/season/season_entity.dart';
import '../../league-standing/routes/league_standing_routes.dart';
import '../controller/seasons_controller.dart';
import '../store/seasons_store.dart';
import '../widgets/card_season.dart';

class SeasonPage extends StatefulWidget {
  const SeasonPage({
    required this.controller,
    required this.store,
    required this.league,
    super.key,
  });

  final SeasonsController controller;
  final SeasonsStore store;
  final LeagueEntity league;

  @override
  State<SeasonPage> createState() => _SeasonPageState();
}

class _SeasonPageState extends State<SeasonPage> {
  late final SeasonsController controller;
  late final SeasonsStore store;

  late final LeagueEntity league;

  @override
  void initState() {
    super.initState();

    controller = widget.controller;
    store = widget.store;

    league = widget.league;

    fetchSeasons();
  }

  @override
  void dispose() {
    store.dispose();

    super.dispose();
  }

  void fetchSeasons() {
    controller.getSeasonsByIdLeague(league.id);
  }

  void onTapSeason(SeasonEntity season) {
    Map arguments = {
      'league': league,
      'season': season,
    };

    Navigator.pushNamed(context, LeagueStandingRoutes.LEAGUE_STANDINGS, arguments: arguments);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CsAppbar(title: 'Temporadas'),
      body: Observer(
        builder: (_) {
          if (store.loading) {
            return const CsLoadingIndicator();
          }

          if (store.hasError) {
            return const ErrorDataWidget();
          }

          if (store.seasons.isEmpty) {
            return const NoDataWidget();
          }

          return ListView.separated(
            itemCount: store.seasons.length,
            padding: const EdgeInsets.all(10),
            itemBuilder: (_, index) {
              final season = store.seasons[index];

              return CardSeason(
                season: season,
                onTap: () => onTapSeason(season),
              );
            },
            separatorBuilder: (_, _) => const SizedBox(height: 10),
          );
        },
      ),
    );
  }
}
