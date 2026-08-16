import 'package:mobx/mobx.dart';

import '../../../domain/entities/season/season_entity.dart';

part 'seasons_store.g.dart';

class SeasonsStore = _SeasonsStore with _$SeasonsStore;

abstract class _SeasonsStore with Store {
  @observable
  ObservableList<SeasonEntity> _seasons = ObservableList();

  @observable
  bool loading = false;

  @observable
  bool hasError = false;

  @computed
  List<SeasonEntity> get seasons => _seasons.toList();

  @action
  void setSeasons(List<SeasonEntity> seasons) {
    _seasons = ObservableList.of(seasons);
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
    _seasons.clear();
    loading = false;
    hasError = false;
  }
}
