import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../../../core/widgets/appbar/cs_appbar.dart';
import '../../../../core/widgets/progress-indicator/cs_loading_indicator.dart';
import '../../../../core/widgets/textfield/cs_text_form_field.dart';
import '../../../../core/widgets/view-data/error_data_widget.dart';
import '../../../../core/widgets/view-data/no_data_widget.dart';
import '../../../domain/entities/league/league_entity.dart';
import '../../seasons/routes/seasons_routes.dart';
import '../controller/leagues_controller.dart';
import '../store/leagues_store.dart';
import '../widgets/card_league.dart';

class LeaguesPage extends StatefulWidget {
  const LeaguesPage({
    required this.controller,
    required this.store,
    super.key,
  });

  final LeaguesController controller;
  final LeaguesStore store;

  @override
  State<LeaguesPage> createState() => _LeaguesPageState();
}

class _LeaguesPageState extends State<LeaguesPage> {
  late final LeaguesController controller;
  late final LeaguesStore store;

  @override
  void initState() {
    super.initState();

    controller = widget.controller;
    store = widget.store;

    fetchLeagues();
  }

  @override
  void dispose() {
    store.dispose();

    super.dispose();
  }

  void fetchLeagues() {
    controller.getLeagues();
  }

  void onTapLeague(LeagueEntity league) {
    Navigator.of(context).pushNamed(SeasonsRoutes.LEAGUE_SEASONS, arguments: league);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CsAppbar(title: 'Ligas'),
      body: Observer(
        builder: (_) {
          if (store.loading) {
            return const CsLoadingIndicator();
          }

          if (store.hasError) {
            return const ErrorDataWidget();
          }

          if (store.leagues.isEmpty) {
            return const NoDataWidget();
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: CsTextFormField(
                  hintText: 'Pesquisar...',
                  onChanged: (value) {
                    store.setWhere(value);
                  },
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: store.filteredLeagues.length,
                  padding: const EdgeInsets.all(10),
                  itemBuilder: (_, index) {
                    final league = store.filteredLeagues[index];

                    return CardLeague(
                      league: league,
                      onTap: () => onTapLeague(league),
                    );
                  },
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
