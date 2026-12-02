part of 'search_bloc.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.queryChanged(String query) = SearchQueryChanged;
  const factory SearchEvent.selectSuggestion(Place place) = SelectSuggestion;
  const factory SearchEvent.loadSearchHistory() = LoadSearchHistory;
  const factory SearchEvent.clearSearchHistory() = ClearSearchHistory;
  const factory SearchEvent.changeSource(SearchSource source) = ChangeSource;
  const factory SearchEvent.updateConfig({
    bool? isGoogleEnabled,
    bool? isOpenMapEnabled,
  }) = UpdateConfig;
}
