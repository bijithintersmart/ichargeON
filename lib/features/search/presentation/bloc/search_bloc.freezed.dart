// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SearchEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchEventCopyWith<$Res> {
  factory $SearchEventCopyWith(
          SearchEvent value, $Res Function(SearchEvent) then) =
      _$SearchEventCopyWithImpl<$Res, SearchEvent>;
}

/// @nodoc
class _$SearchEventCopyWithImpl<$Res, $Val extends SearchEvent>
    implements $SearchEventCopyWith<$Res> {
  _$SearchEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SearchQueryChangedImplCopyWith<$Res> {
  factory _$$SearchQueryChangedImplCopyWith(_$SearchQueryChangedImpl value,
          $Res Function(_$SearchQueryChangedImpl) then) =
      __$$SearchQueryChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$SearchQueryChangedImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$SearchQueryChangedImpl>
    implements _$$SearchQueryChangedImplCopyWith<$Res> {
  __$$SearchQueryChangedImplCopyWithImpl(_$SearchQueryChangedImpl _value,
      $Res Function(_$SearchQueryChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
  }) {
    return _then(_$SearchQueryChangedImpl(
      null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchQueryChangedImpl implements SearchQueryChanged {
  const _$SearchQueryChangedImpl(this.query);

  @override
  final String query;

  @override
  String toString() {
    return 'SearchEvent.queryChanged(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchQueryChangedImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchQueryChangedImplCopyWith<_$SearchQueryChangedImpl> get copyWith =>
      __$$SearchQueryChangedImplCopyWithImpl<_$SearchQueryChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) {
    return queryChanged(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) {
    return queryChanged?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) {
    if (queryChanged != null) {
      return queryChanged(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) {
    return queryChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) {
    return queryChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) {
    if (queryChanged != null) {
      return queryChanged(this);
    }
    return orElse();
  }
}

abstract class SearchQueryChanged implements SearchEvent {
  const factory SearchQueryChanged(final String query) =
      _$SearchQueryChangedImpl;

  String get query;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchQueryChangedImplCopyWith<_$SearchQueryChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectSuggestionImplCopyWith<$Res> {
  factory _$$SelectSuggestionImplCopyWith(_$SelectSuggestionImpl value,
          $Res Function(_$SelectSuggestionImpl) then) =
      __$$SelectSuggestionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Place place});

  $PlaceCopyWith<$Res> get place;
}

/// @nodoc
class __$$SelectSuggestionImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$SelectSuggestionImpl>
    implements _$$SelectSuggestionImplCopyWith<$Res> {
  __$$SelectSuggestionImplCopyWithImpl(_$SelectSuggestionImpl _value,
      $Res Function(_$SelectSuggestionImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? place = null,
  }) {
    return _then(_$SelectSuggestionImpl(
      null == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as Place,
    ));
  }

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlaceCopyWith<$Res> get place {
    return $PlaceCopyWith<$Res>(_value.place, (value) {
      return _then(_value.copyWith(place: value));
    });
  }
}

/// @nodoc

class _$SelectSuggestionImpl implements SelectSuggestion {
  const _$SelectSuggestionImpl(this.place);

  @override
  final Place place;

  @override
  String toString() {
    return 'SearchEvent.selectSuggestion(place: $place)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectSuggestionImpl &&
            (identical(other.place, place) || other.place == place));
  }

  @override
  int get hashCode => Object.hash(runtimeType, place);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectSuggestionImplCopyWith<_$SelectSuggestionImpl> get copyWith =>
      __$$SelectSuggestionImplCopyWithImpl<_$SelectSuggestionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) {
    return selectSuggestion(place);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) {
    return selectSuggestion?.call(place);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) {
    if (selectSuggestion != null) {
      return selectSuggestion(place);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) {
    return selectSuggestion(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) {
    return selectSuggestion?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) {
    if (selectSuggestion != null) {
      return selectSuggestion(this);
    }
    return orElse();
  }
}

abstract class SelectSuggestion implements SearchEvent {
  const factory SelectSuggestion(final Place place) = _$SelectSuggestionImpl;

  Place get place;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectSuggestionImplCopyWith<_$SelectSuggestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadSearchHistoryImplCopyWith<$Res> {
  factory _$$LoadSearchHistoryImplCopyWith(_$LoadSearchHistoryImpl value,
          $Res Function(_$LoadSearchHistoryImpl) then) =
      __$$LoadSearchHistoryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadSearchHistoryImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$LoadSearchHistoryImpl>
    implements _$$LoadSearchHistoryImplCopyWith<$Res> {
  __$$LoadSearchHistoryImplCopyWithImpl(_$LoadSearchHistoryImpl _value,
      $Res Function(_$LoadSearchHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadSearchHistoryImpl implements LoadSearchHistory {
  const _$LoadSearchHistoryImpl();

  @override
  String toString() {
    return 'SearchEvent.loadSearchHistory()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadSearchHistoryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) {
    return loadSearchHistory();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) {
    return loadSearchHistory?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) {
    if (loadSearchHistory != null) {
      return loadSearchHistory();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) {
    return loadSearchHistory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) {
    return loadSearchHistory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) {
    if (loadSearchHistory != null) {
      return loadSearchHistory(this);
    }
    return orElse();
  }
}

abstract class LoadSearchHistory implements SearchEvent {
  const factory LoadSearchHistory() = _$LoadSearchHistoryImpl;
}

/// @nodoc
abstract class _$$ClearSearchHistoryImplCopyWith<$Res> {
  factory _$$ClearSearchHistoryImplCopyWith(_$ClearSearchHistoryImpl value,
          $Res Function(_$ClearSearchHistoryImpl) then) =
      __$$ClearSearchHistoryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearSearchHistoryImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$ClearSearchHistoryImpl>
    implements _$$ClearSearchHistoryImplCopyWith<$Res> {
  __$$ClearSearchHistoryImplCopyWithImpl(_$ClearSearchHistoryImpl _value,
      $Res Function(_$ClearSearchHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearSearchHistoryImpl implements ClearSearchHistory {
  const _$ClearSearchHistoryImpl();

  @override
  String toString() {
    return 'SearchEvent.clearSearchHistory()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearSearchHistoryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) {
    return clearSearchHistory();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) {
    return clearSearchHistory?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) {
    if (clearSearchHistory != null) {
      return clearSearchHistory();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) {
    return clearSearchHistory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) {
    return clearSearchHistory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) {
    if (clearSearchHistory != null) {
      return clearSearchHistory(this);
    }
    return orElse();
  }
}

abstract class ClearSearchHistory implements SearchEvent {
  const factory ClearSearchHistory() = _$ClearSearchHistoryImpl;
}

/// @nodoc
abstract class _$$ChangeSourceImplCopyWith<$Res> {
  factory _$$ChangeSourceImplCopyWith(
          _$ChangeSourceImpl value, $Res Function(_$ChangeSourceImpl) then) =
      __$$ChangeSourceImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SearchSource source});
}

/// @nodoc
class __$$ChangeSourceImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$ChangeSourceImpl>
    implements _$$ChangeSourceImplCopyWith<$Res> {
  __$$ChangeSourceImplCopyWithImpl(
      _$ChangeSourceImpl _value, $Res Function(_$ChangeSourceImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
  }) {
    return _then(_$ChangeSourceImpl(
      null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as SearchSource,
    ));
  }
}

/// @nodoc

class _$ChangeSourceImpl implements ChangeSource {
  const _$ChangeSourceImpl(this.source);

  @override
  final SearchSource source;

  @override
  String toString() {
    return 'SearchEvent.changeSource(source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeSourceImpl &&
            (identical(other.source, source) || other.source == source));
  }

  @override
  int get hashCode => Object.hash(runtimeType, source);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeSourceImplCopyWith<_$ChangeSourceImpl> get copyWith =>
      __$$ChangeSourceImplCopyWithImpl<_$ChangeSourceImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) {
    return changeSource(source);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) {
    return changeSource?.call(source);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) {
    if (changeSource != null) {
      return changeSource(source);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) {
    return changeSource(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) {
    return changeSource?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) {
    if (changeSource != null) {
      return changeSource(this);
    }
    return orElse();
  }
}

abstract class ChangeSource implements SearchEvent {
  const factory ChangeSource(final SearchSource source) = _$ChangeSourceImpl;

  SearchSource get source;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeSourceImplCopyWith<_$ChangeSourceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateConfigImplCopyWith<$Res> {
  factory _$$UpdateConfigImplCopyWith(
          _$UpdateConfigImpl value, $Res Function(_$UpdateConfigImpl) then) =
      __$$UpdateConfigImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool? isGoogleEnabled, bool? isOpenMapEnabled});
}

/// @nodoc
class __$$UpdateConfigImplCopyWithImpl<$Res>
    extends _$SearchEventCopyWithImpl<$Res, _$UpdateConfigImpl>
    implements _$$UpdateConfigImplCopyWith<$Res> {
  __$$UpdateConfigImplCopyWithImpl(
      _$UpdateConfigImpl _value, $Res Function(_$UpdateConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGoogleEnabled = freezed,
    Object? isOpenMapEnabled = freezed,
  }) {
    return _then(_$UpdateConfigImpl(
      isGoogleEnabled: freezed == isGoogleEnabled
          ? _value.isGoogleEnabled
          : isGoogleEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isOpenMapEnabled: freezed == isOpenMapEnabled
          ? _value.isOpenMapEnabled
          : isOpenMapEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class _$UpdateConfigImpl implements UpdateConfig {
  const _$UpdateConfigImpl({this.isGoogleEnabled, this.isOpenMapEnabled});

  @override
  final bool? isGoogleEnabled;
  @override
  final bool? isOpenMapEnabled;

  @override
  String toString() {
    return 'SearchEvent.updateConfig(isGoogleEnabled: $isGoogleEnabled, isOpenMapEnabled: $isOpenMapEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateConfigImpl &&
            (identical(other.isGoogleEnabled, isGoogleEnabled) ||
                other.isGoogleEnabled == isGoogleEnabled) &&
            (identical(other.isOpenMapEnabled, isOpenMapEnabled) ||
                other.isOpenMapEnabled == isOpenMapEnabled));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isGoogleEnabled, isOpenMapEnabled);

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateConfigImplCopyWith<_$UpdateConfigImpl> get copyWith =>
      __$$UpdateConfigImplCopyWithImpl<_$UpdateConfigImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query) queryChanged,
    required TResult Function(Place place) selectSuggestion,
    required TResult Function() loadSearchHistory,
    required TResult Function() clearSearchHistory,
    required TResult Function(SearchSource source) changeSource,
    required TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)
        updateConfig,
  }) {
    return updateConfig(isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query)? queryChanged,
    TResult? Function(Place place)? selectSuggestion,
    TResult? Function()? loadSearchHistory,
    TResult? Function()? clearSearchHistory,
    TResult? Function(SearchSource source)? changeSource,
    TResult? Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
  }) {
    return updateConfig?.call(isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query)? queryChanged,
    TResult Function(Place place)? selectSuggestion,
    TResult Function()? loadSearchHistory,
    TResult Function()? clearSearchHistory,
    TResult Function(SearchSource source)? changeSource,
    TResult Function(bool? isGoogleEnabled, bool? isOpenMapEnabled)?
        updateConfig,
    required TResult orElse(),
  }) {
    if (updateConfig != null) {
      return updateConfig(isGoogleEnabled, isOpenMapEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchQueryChanged value) queryChanged,
    required TResult Function(SelectSuggestion value) selectSuggestion,
    required TResult Function(LoadSearchHistory value) loadSearchHistory,
    required TResult Function(ClearSearchHistory value) clearSearchHistory,
    required TResult Function(ChangeSource value) changeSource,
    required TResult Function(UpdateConfig value) updateConfig,
  }) {
    return updateConfig(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchQueryChanged value)? queryChanged,
    TResult? Function(SelectSuggestion value)? selectSuggestion,
    TResult? Function(LoadSearchHistory value)? loadSearchHistory,
    TResult? Function(ClearSearchHistory value)? clearSearchHistory,
    TResult? Function(ChangeSource value)? changeSource,
    TResult? Function(UpdateConfig value)? updateConfig,
  }) {
    return updateConfig?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchQueryChanged value)? queryChanged,
    TResult Function(SelectSuggestion value)? selectSuggestion,
    TResult Function(LoadSearchHistory value)? loadSearchHistory,
    TResult Function(ClearSearchHistory value)? clearSearchHistory,
    TResult Function(ChangeSource value)? changeSource,
    TResult Function(UpdateConfig value)? updateConfig,
    required TResult orElse(),
  }) {
    if (updateConfig != null) {
      return updateConfig(this);
    }
    return orElse();
  }
}

abstract class UpdateConfig implements SearchEvent {
  const factory UpdateConfig(
      {final bool? isGoogleEnabled,
      final bool? isOpenMapEnabled}) = _$UpdateConfigImpl;

  bool? get isGoogleEnabled;
  bool? get isOpenMapEnabled;

  /// Create a copy of SearchEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateConfigImplCopyWith<_$UpdateConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SearchState {
  bool get isGoogleEnabled => throw _privateConstructorUsedError;
  bool get isOpenMapEnabled => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        initial,
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        loading,
    required TResult Function(
            List<Place> suggestions,
            List<Place> searchHistory,
            SearchSource source,
            bool isGoogleEnabled,
            bool isOpenMapEnabled)
        loaded,
    required TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)
        error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult? Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult? Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SearchError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SearchError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchStateCopyWith<SearchState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchStateCopyWith<$Res> {
  factory $SearchStateCopyWith(
          SearchState value, $Res Function(SearchState) then) =
      _$SearchStateCopyWithImpl<$Res, SearchState>;
  @useResult
  $Res call({bool isGoogleEnabled, bool isOpenMapEnabled});
}

/// @nodoc
class _$SearchStateCopyWithImpl<$Res, $Val extends SearchState>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGoogleEnabled = null,
    Object? isOpenMapEnabled = null,
  }) {
    return _then(_value.copyWith(
      isGoogleEnabled: null == isGoogleEnabled
          ? _value.isGoogleEnabled
          : isGoogleEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpenMapEnabled: null == isOpenMapEnabled
          ? _value.isOpenMapEnabled
          : isOpenMapEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SearchInitialImplCopyWith<$Res>
    implements $SearchStateCopyWith<$Res> {
  factory _$$SearchInitialImplCopyWith(
          _$SearchInitialImpl value, $Res Function(_$SearchInitialImpl) then) =
      __$$SearchInitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isGoogleEnabled, bool isOpenMapEnabled});
}

/// @nodoc
class __$$SearchInitialImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchInitialImpl>
    implements _$$SearchInitialImplCopyWith<$Res> {
  __$$SearchInitialImplCopyWithImpl(
      _$SearchInitialImpl _value, $Res Function(_$SearchInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGoogleEnabled = null,
    Object? isOpenMapEnabled = null,
  }) {
    return _then(_$SearchInitialImpl(
      isGoogleEnabled: null == isGoogleEnabled
          ? _value.isGoogleEnabled
          : isGoogleEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpenMapEnabled: null == isOpenMapEnabled
          ? _value.isOpenMapEnabled
          : isOpenMapEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SearchInitialImpl implements SearchInitial {
  const _$SearchInitialImpl(
      {this.isGoogleEnabled = true, this.isOpenMapEnabled = true});

  @override
  @JsonKey()
  final bool isGoogleEnabled;
  @override
  @JsonKey()
  final bool isOpenMapEnabled;

  @override
  String toString() {
    return 'SearchState.initial(isGoogleEnabled: $isGoogleEnabled, isOpenMapEnabled: $isOpenMapEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchInitialImpl &&
            (identical(other.isGoogleEnabled, isGoogleEnabled) ||
                other.isGoogleEnabled == isGoogleEnabled) &&
            (identical(other.isOpenMapEnabled, isOpenMapEnabled) ||
                other.isOpenMapEnabled == isOpenMapEnabled));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isGoogleEnabled, isOpenMapEnabled);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchInitialImplCopyWith<_$SearchInitialImpl> get copyWith =>
      __$$SearchInitialImplCopyWithImpl<_$SearchInitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        initial,
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        loading,
    required TResult Function(
            List<Place> suggestions,
            List<Place> searchHistory,
            SearchSource source,
            bool isGoogleEnabled,
            bool isOpenMapEnabled)
        loaded,
    required TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)
        error,
  }) {
    return initial(isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult? Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult? Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
  }) {
    return initial?.call(isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(isGoogleEnabled, isOpenMapEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SearchError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SearchError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class SearchInitial implements SearchState {
  const factory SearchInitial(
      {final bool isGoogleEnabled,
      final bool isOpenMapEnabled}) = _$SearchInitialImpl;

  @override
  bool get isGoogleEnabled;
  @override
  bool get isOpenMapEnabled;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchInitialImplCopyWith<_$SearchInitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchLoadingImplCopyWith<$Res>
    implements $SearchStateCopyWith<$Res> {
  factory _$$SearchLoadingImplCopyWith(
          _$SearchLoadingImpl value, $Res Function(_$SearchLoadingImpl) then) =
      __$$SearchLoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isGoogleEnabled, bool isOpenMapEnabled});
}

/// @nodoc
class __$$SearchLoadingImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchLoadingImpl>
    implements _$$SearchLoadingImplCopyWith<$Res> {
  __$$SearchLoadingImplCopyWithImpl(
      _$SearchLoadingImpl _value, $Res Function(_$SearchLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGoogleEnabled = null,
    Object? isOpenMapEnabled = null,
  }) {
    return _then(_$SearchLoadingImpl(
      isGoogleEnabled: null == isGoogleEnabled
          ? _value.isGoogleEnabled
          : isGoogleEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpenMapEnabled: null == isOpenMapEnabled
          ? _value.isOpenMapEnabled
          : isOpenMapEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SearchLoadingImpl implements SearchLoading {
  const _$SearchLoadingImpl(
      {this.isGoogleEnabled = true, this.isOpenMapEnabled = true});

  @override
  @JsonKey()
  final bool isGoogleEnabled;
  @override
  @JsonKey()
  final bool isOpenMapEnabled;

  @override
  String toString() {
    return 'SearchState.loading(isGoogleEnabled: $isGoogleEnabled, isOpenMapEnabled: $isOpenMapEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchLoadingImpl &&
            (identical(other.isGoogleEnabled, isGoogleEnabled) ||
                other.isGoogleEnabled == isGoogleEnabled) &&
            (identical(other.isOpenMapEnabled, isOpenMapEnabled) ||
                other.isOpenMapEnabled == isOpenMapEnabled));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isGoogleEnabled, isOpenMapEnabled);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchLoadingImplCopyWith<_$SearchLoadingImpl> get copyWith =>
      __$$SearchLoadingImplCopyWithImpl<_$SearchLoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        initial,
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        loading,
    required TResult Function(
            List<Place> suggestions,
            List<Place> searchHistory,
            SearchSource source,
            bool isGoogleEnabled,
            bool isOpenMapEnabled)
        loaded,
    required TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)
        error,
  }) {
    return loading(isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult? Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult? Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
  }) {
    return loading?.call(isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(isGoogleEnabled, isOpenMapEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SearchError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SearchError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class SearchLoading implements SearchState {
  const factory SearchLoading(
      {final bool isGoogleEnabled,
      final bool isOpenMapEnabled}) = _$SearchLoadingImpl;

  @override
  bool get isGoogleEnabled;
  @override
  bool get isOpenMapEnabled;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchLoadingImplCopyWith<_$SearchLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchLoadedImplCopyWith<$Res>
    implements $SearchStateCopyWith<$Res> {
  factory _$$SearchLoadedImplCopyWith(
          _$SearchLoadedImpl value, $Res Function(_$SearchLoadedImpl) then) =
      __$$SearchLoadedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Place> suggestions,
      List<Place> searchHistory,
      SearchSource source,
      bool isGoogleEnabled,
      bool isOpenMapEnabled});
}

/// @nodoc
class __$$SearchLoadedImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchLoadedImpl>
    implements _$$SearchLoadedImplCopyWith<$Res> {
  __$$SearchLoadedImplCopyWithImpl(
      _$SearchLoadedImpl _value, $Res Function(_$SearchLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? suggestions = null,
    Object? searchHistory = null,
    Object? source = null,
    Object? isGoogleEnabled = null,
    Object? isOpenMapEnabled = null,
  }) {
    return _then(_$SearchLoadedImpl(
      suggestions: null == suggestions
          ? _value._suggestions
          : suggestions // ignore: cast_nullable_to_non_nullable
              as List<Place>,
      searchHistory: null == searchHistory
          ? _value._searchHistory
          : searchHistory // ignore: cast_nullable_to_non_nullable
              as List<Place>,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as SearchSource,
      isGoogleEnabled: null == isGoogleEnabled
          ? _value.isGoogleEnabled
          : isGoogleEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpenMapEnabled: null == isOpenMapEnabled
          ? _value.isOpenMapEnabled
          : isOpenMapEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SearchLoadedImpl implements SearchLoaded {
  const _$SearchLoadedImpl(
      {required final List<Place> suggestions,
      required final List<Place> searchHistory,
      this.source = SearchSource.google,
      this.isGoogleEnabled = true,
      this.isOpenMapEnabled = true})
      : _suggestions = suggestions,
        _searchHistory = searchHistory;

  final List<Place> _suggestions;
  @override
  List<Place> get suggestions {
    if (_suggestions is EqualUnmodifiableListView) return _suggestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestions);
  }

  final List<Place> _searchHistory;
  @override
  List<Place> get searchHistory {
    if (_searchHistory is EqualUnmodifiableListView) return _searchHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchHistory);
  }

  @override
  @JsonKey()
  final SearchSource source;
  @override
  @JsonKey()
  final bool isGoogleEnabled;
  @override
  @JsonKey()
  final bool isOpenMapEnabled;

  @override
  String toString() {
    return 'SearchState.loaded(suggestions: $suggestions, searchHistory: $searchHistory, source: $source, isGoogleEnabled: $isGoogleEnabled, isOpenMapEnabled: $isOpenMapEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchLoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._suggestions, _suggestions) &&
            const DeepCollectionEquality()
                .equals(other._searchHistory, _searchHistory) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.isGoogleEnabled, isGoogleEnabled) ||
                other.isGoogleEnabled == isGoogleEnabled) &&
            (identical(other.isOpenMapEnabled, isOpenMapEnabled) ||
                other.isOpenMapEnabled == isOpenMapEnabled));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_suggestions),
      const DeepCollectionEquality().hash(_searchHistory),
      source,
      isGoogleEnabled,
      isOpenMapEnabled);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchLoadedImplCopyWith<_$SearchLoadedImpl> get copyWith =>
      __$$SearchLoadedImplCopyWithImpl<_$SearchLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        initial,
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        loading,
    required TResult Function(
            List<Place> suggestions,
            List<Place> searchHistory,
            SearchSource source,
            bool isGoogleEnabled,
            bool isOpenMapEnabled)
        loaded,
    required TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)
        error,
  }) {
    return loaded(
        suggestions, searchHistory, source, isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult? Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult? Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
  }) {
    return loaded?.call(
        suggestions, searchHistory, source, isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(suggestions, searchHistory, source, isGoogleEnabled,
          isOpenMapEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SearchError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SearchError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class SearchLoaded implements SearchState {
  const factory SearchLoaded(
      {required final List<Place> suggestions,
      required final List<Place> searchHistory,
      final SearchSource source,
      final bool isGoogleEnabled,
      final bool isOpenMapEnabled}) = _$SearchLoadedImpl;

  List<Place> get suggestions;
  List<Place> get searchHistory;
  SearchSource get source;
  @override
  bool get isGoogleEnabled;
  @override
  bool get isOpenMapEnabled;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchLoadedImplCopyWith<_$SearchLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchErrorImplCopyWith<$Res>
    implements $SearchStateCopyWith<$Res> {
  factory _$$SearchErrorImplCopyWith(
          _$SearchErrorImpl value, $Res Function(_$SearchErrorImpl) then) =
      __$$SearchErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, bool isGoogleEnabled, bool isOpenMapEnabled});
}

/// @nodoc
class __$$SearchErrorImplCopyWithImpl<$Res>
    extends _$SearchStateCopyWithImpl<$Res, _$SearchErrorImpl>
    implements _$$SearchErrorImplCopyWith<$Res> {
  __$$SearchErrorImplCopyWithImpl(
      _$SearchErrorImpl _value, $Res Function(_$SearchErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? isGoogleEnabled = null,
    Object? isOpenMapEnabled = null,
  }) {
    return _then(_$SearchErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      isGoogleEnabled: null == isGoogleEnabled
          ? _value.isGoogleEnabled
          : isGoogleEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpenMapEnabled: null == isOpenMapEnabled
          ? _value.isOpenMapEnabled
          : isOpenMapEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SearchErrorImpl implements SearchError {
  const _$SearchErrorImpl(this.message,
      {this.isGoogleEnabled = true, this.isOpenMapEnabled = true});

  @override
  final String message;
  @override
  @JsonKey()
  final bool isGoogleEnabled;
  @override
  @JsonKey()
  final bool isOpenMapEnabled;

  @override
  String toString() {
    return 'SearchState.error(message: $message, isGoogleEnabled: $isGoogleEnabled, isOpenMapEnabled: $isOpenMapEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.isGoogleEnabled, isGoogleEnabled) ||
                other.isGoogleEnabled == isGoogleEnabled) &&
            (identical(other.isOpenMapEnabled, isOpenMapEnabled) ||
                other.isOpenMapEnabled == isOpenMapEnabled));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, isGoogleEnabled, isOpenMapEnabled);

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchErrorImplCopyWith<_$SearchErrorImpl> get copyWith =>
      __$$SearchErrorImplCopyWithImpl<_$SearchErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        initial,
    required TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)
        loading,
    required TResult Function(
            List<Place> suggestions,
            List<Place> searchHistory,
            SearchSource source,
            bool isGoogleEnabled,
            bool isOpenMapEnabled)
        loaded,
    required TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)
        error,
  }) {
    return error(message, isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult? Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult? Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult? Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
  }) {
    return error?.call(message, isGoogleEnabled, isOpenMapEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? initial,
    TResult Function(bool isGoogleEnabled, bool isOpenMapEnabled)? loading,
    TResult Function(List<Place> suggestions, List<Place> searchHistory,
            SearchSource source, bool isGoogleEnabled, bool isOpenMapEnabled)?
        loaded,
    TResult Function(
            String message, bool isGoogleEnabled, bool isOpenMapEnabled)?
        error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, isGoogleEnabled, isOpenMapEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchInitial value) initial,
    required TResult Function(SearchLoading value) loading,
    required TResult Function(SearchLoaded value) loaded,
    required TResult Function(SearchError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchInitial value)? initial,
    TResult? Function(SearchLoading value)? loading,
    TResult? Function(SearchLoaded value)? loaded,
    TResult? Function(SearchError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchInitial value)? initial,
    TResult Function(SearchLoading value)? loading,
    TResult Function(SearchLoaded value)? loaded,
    TResult Function(SearchError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class SearchError implements SearchState {
  const factory SearchError(final String message,
      {final bool isGoogleEnabled,
      final bool isOpenMapEnabled}) = _$SearchErrorImpl;

  String get message;
  @override
  bool get isGoogleEnabled;
  @override
  bool get isOpenMapEnabled;

  /// Create a copy of SearchState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchErrorImplCopyWith<_$SearchErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
