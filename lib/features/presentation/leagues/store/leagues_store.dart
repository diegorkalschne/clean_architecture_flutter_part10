// ignore_for_file: prefer_final_fields

import 'package:mobx/mobx.dart';

import '../../../domain/entities/league/league_entity.dart';

part 'leagues_store.g.dart';

class LeaguesStore = _LeaguesStore with _$LeaguesStore;

abstract class _LeaguesStore with Store {
  @observable
  ObservableList<LeagueEntity> _leagues = ObservableList();

  @observable
  String where = '';

  @observable
  bool loading = false;

  @observable
  bool hasError = false;

  @computed
  List<LeagueEntity> get leagues => _leagues.toList();

  @computed
  List<LeagueEntity> get filteredLeagues {
    if (where.isEmpty) {
      return leagues;
    }

    return leagues.where((e) => e.name.toLowerCase().contains(where.toLowerCase())).toList();
  }

  @action
  void setLeagues(List<LeagueEntity> leagues) {
    _leagues = ObservableList.of(leagues);
  }

  @action
  void setWhere(String where) {
    this.where = where;
  }

  @action
  void setLoading({required bool value}) {
    loading = value;
  }

  @action
  void setHasError({required bool value}) {
    hasError = value;
  }

  @action
  void dispose() {
    _leagues.clear();
    where = '';
    loading = false;
    hasError = false;
  }
}
