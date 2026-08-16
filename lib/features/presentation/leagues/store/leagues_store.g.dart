// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leagues_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LeaguesStore on _LeaguesStore, Store {
  Computed<List<LeagueEntity>>? _$leaguesComputed;

  @override
  List<LeagueEntity> get leagues =>
      (_$leaguesComputed ??= Computed<List<LeagueEntity>>(
        () => super.leagues,
        name: '_LeaguesStore.leagues',
      )).value;
  Computed<List<LeagueEntity>>? _$filteredLeaguesComputed;

  @override
  List<LeagueEntity> get filteredLeagues =>
      (_$filteredLeaguesComputed ??= Computed<List<LeagueEntity>>(
        () => super.filteredLeagues,
        name: '_LeaguesStore.filteredLeagues',
      )).value;

  late final _$_leaguesAtom = Atom(
    name: '_LeaguesStore._leagues',
    context: context,
  );

  @override
  ObservableList<LeagueEntity> get _leagues {
    _$_leaguesAtom.reportRead();
    return super._leagues;
  }

  @override
  set _leagues(ObservableList<LeagueEntity> value) {
    _$_leaguesAtom.reportWrite(value, super._leagues, () {
      super._leagues = value;
    });
  }

  late final _$whereAtom = Atom(name: '_LeaguesStore.where', context: context);

  @override
  String get where {
    _$whereAtom.reportRead();
    return super.where;
  }

  @override
  set where(String value) {
    _$whereAtom.reportWrite(value, super.where, () {
      super.where = value;
    });
  }

  late final _$loadingAtom = Atom(
    name: '_LeaguesStore.loading',
    context: context,
  );

  @override
  bool get loading {
    _$loadingAtom.reportRead();
    return super.loading;
  }

  @override
  set loading(bool value) {
    _$loadingAtom.reportWrite(value, super.loading, () {
      super.loading = value;
    });
  }

  late final _$hasErrorAtom = Atom(
    name: '_LeaguesStore.hasError',
    context: context,
  );

  @override
  bool get hasError {
    _$hasErrorAtom.reportRead();
    return super.hasError;
  }

  @override
  set hasError(bool value) {
    _$hasErrorAtom.reportWrite(value, super.hasError, () {
      super.hasError = value;
    });
  }

  late final _$_LeaguesStoreActionController = ActionController(
    name: '_LeaguesStore',
    context: context,
  );

  @override
  void setLeagues(List<LeagueEntity> leagues) {
    final _$actionInfo = _$_LeaguesStoreActionController.startAction(
      name: '_LeaguesStore.setLeagues',
    );
    try {
      return super.setLeagues(leagues);
    } finally {
      _$_LeaguesStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setWhere(String where) {
    final _$actionInfo = _$_LeaguesStoreActionController.startAction(
      name: '_LeaguesStore.setWhere',
    );
    try {
      return super.setWhere(where);
    } finally {
      _$_LeaguesStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLoading({required bool value}) {
    final _$actionInfo = _$_LeaguesStoreActionController.startAction(
      name: '_LeaguesStore.setLoading',
    );
    try {
      return super.setLoading(value: value);
    } finally {
      _$_LeaguesStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setHasError({required bool value}) {
    final _$actionInfo = _$_LeaguesStoreActionController.startAction(
      name: '_LeaguesStore.setHasError',
    );
    try {
      return super.setHasError(value: value);
    } finally {
      _$_LeaguesStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void dispose() {
    final _$actionInfo = _$_LeaguesStoreActionController.startAction(
      name: '_LeaguesStore.dispose',
    );
    try {
      return super.dispose();
    } finally {
      _$_LeaguesStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
where: ${where},
loading: ${loading},
hasError: ${hasError},
leagues: ${leagues},
filteredLeagues: ${filteredLeagues}
    ''';
  }
}
