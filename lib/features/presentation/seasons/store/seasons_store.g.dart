// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seasons_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SeasonsStore on _SeasonsStore, Store {
  Computed<List<SeasonEntity>>? _$seasonsComputed;

  @override
  List<SeasonEntity> get seasons =>
      (_$seasonsComputed ??= Computed<List<SeasonEntity>>(
        () => super.seasons,
        name: '_SeasonsStore.seasons',
      )).value;

  late final _$_seasonsAtom = Atom(
    name: '_SeasonsStore._seasons',
    context: context,
  );

  @override
  ObservableList<SeasonEntity> get _seasons {
    _$_seasonsAtom.reportRead();
    return super._seasons;
  }

  @override
  set _seasons(ObservableList<SeasonEntity> value) {
    _$_seasonsAtom.reportWrite(value, super._seasons, () {
      super._seasons = value;
    });
  }

  late final _$loadingAtom = Atom(
    name: '_SeasonsStore.loading',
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
    name: '_SeasonsStore.hasError',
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

  late final _$_SeasonsStoreActionController = ActionController(
    name: '_SeasonsStore',
    context: context,
  );

  @override
  void setSeasons(List<SeasonEntity> seasons) {
    final _$actionInfo = _$_SeasonsStoreActionController.startAction(
      name: '_SeasonsStore.setSeasons',
    );
    try {
      return super.setSeasons(seasons);
    } finally {
      _$_SeasonsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLoading({required bool value}) {
    final _$actionInfo = _$_SeasonsStoreActionController.startAction(
      name: '_SeasonsStore.setLoading',
    );
    try {
      return super.setLoading(value: value);
    } finally {
      _$_SeasonsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setHasError({required bool value}) {
    final _$actionInfo = _$_SeasonsStoreActionController.startAction(
      name: '_SeasonsStore.setHasError',
    );
    try {
      return super.setHasError(value: value);
    } finally {
      _$_SeasonsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void dispose() {
    final _$actionInfo = _$_SeasonsStoreActionController.startAction(
      name: '_SeasonsStore.dispose',
    );
    try {
      return super.dispose();
    } finally {
      _$_SeasonsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
loading: ${loading},
hasError: ${hasError},
seasons: ${seasons}
    ''';
  }
}
