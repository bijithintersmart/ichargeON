part of 'search_bloc.dart';

@freezed
class SearchState with _$SearchState {
  const factory SearchState.initial({
    @Default(true) bool isGoogleEnabled,
    @Default(true) bool isOpenMapEnabled,
  }) = SearchInitial;
  const factory SearchState.loading({
    @Default(true) bool isGoogleEnabled,
    @Default(true) bool isOpenMapEnabled,
  }) = SearchLoading;
  const factory SearchState.loaded({
    required List<Place> suggestions,
    required List<Place> searchHistory,
    @Default(SearchSource.google) SearchSource source,
    @Default(true) bool isGoogleEnabled,
    @Default(true) bool isOpenMapEnabled,
  }) = SearchLoaded;
  const factory SearchState.error(
    String message, {
    @Default(true) bool isGoogleEnabled,
    @Default(true) bool isOpenMapEnabled,
  }) = SearchError;
}
