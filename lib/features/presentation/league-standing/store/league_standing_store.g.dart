// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'league_standing_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LeagueStandingStore on _LeagueStandingStore, Store {
  late final _$standingAtom = Atom(
    name: '_LeagueStandingStore.standing',
    context: context,
  );

  @override
  StandingEntity? get standing {
    _$standingAtom.reportRead();
    return super.standing;
  }

  @override
  set standing(StandingEntity? value) {
    _$standingAtom.reportWrite(value, super.standing, () {
      super.standing = value;
    });
  }

  late final _$loadingAtom = Atom(
    name: '_LeagueStandingStore.loading',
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
    name: '_LeagueStandingStore.hasError',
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

  late final _$_LeagueStandingStoreActionController = ActionController(
    name: '_LeagueStandingStore',
    context: context,
  );

  @override
  void setLeagueStanding(StandingEntity standing) {
    final _$actionInfo = _$_LeagueStandingStoreActionController.startAction(
      name: '_LeagueStandingStore.setLeagueStanding',
    );
    try {
      return super.setLeagueStanding(standing);
    } finally {
      _$_LeagueStandingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLoading({required bool value}) {
    final _$actionInfo = _$_LeagueStandingStoreActionController.startAction(
      name: '_LeagueStandingStore.setLoading',
    );
    try {
      return super.setLoading(value: value);
    } finally {
      _$_LeagueStandingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setHasError({required bool value}) {
    final _$actionInfo = _$_LeagueStandingStoreActionController.startAction(
      name: '_LeagueStandingStore.setHasError',
    );
    try {
      return super.setHasError(value: value);
    } finally {
      _$_LeagueStandingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void dispose() {
    final _$actionInfo = _$_LeagueStandingStoreActionController.startAction(
      name: '_LeagueStandingStore.dispose',
    );
    try {
      return super.dispose();
    } finally {
      _$_LeagueStandingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
standing: ${standing},
loading: ${loading},
hasError: ${hasError}
    ''';
  }
}
