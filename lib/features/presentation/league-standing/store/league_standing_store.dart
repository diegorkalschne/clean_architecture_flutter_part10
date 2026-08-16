import 'package:mobx/mobx.dart';

import '../../../domain/entities/standing/standing_entity.dart';

part 'league_standing_store.g.dart';

class LeagueStandingStore = _LeagueStandingStore with _$LeagueStandingStore;

abstract class _LeagueStandingStore with Store {
  @observable
  StandingEntity? standing;

  @observable
  bool loading = false;

  @observable
  bool hasError = false;

  @action
  void setLeagueStanding(StandingEntity standing) {
    this.standing = standing;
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
    standing = null;
    loading = false;
    hasError = false;
  }
}
