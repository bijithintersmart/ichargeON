import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';
import 'package:ichargeon/features/search/domain/repositories/repository.dart';

part 'search_event.dart';
part 'search_state.dart';
part 'search_bloc.freezed.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GlobalLocalStorage localStorage = GlobalLocalStorage();
  final SearchRepostiory searchRepostiory;
  List<Place> _searchHistory = [];
  SearchSource _currentSource = SearchSource.server;
  String _lastQuery = "";

  bool isGoogleEnabled = true;
  bool isOpenMapEnabled = false;

  SearchBloc({
    required this.searchRepostiory,
  }) : super(const SearchState.initial()) {
    on<SearchEvent>((event, emit) async {
      await event.when(
        queryChanged: (query) async {
          _lastQuery = query;
          if (query.isEmpty) {
            emit(SearchState.loaded(
              suggestions: [],
              searchHistory: _searchHistory,
              source: _currentSource,
              isGoogleEnabled: isGoogleEnabled,
              isOpenMapEnabled: isOpenMapEnabled,
            ));
            return;
          }

          // If current source is disabled, try to switch to the enabled one
          if (_currentSource == SearchSource.google && !isGoogleEnabled) {
            if (isOpenMapEnabled) {
              _currentSource = SearchSource.osm;
            } else {
              // Both disabled? Return empty
              emit(SearchState.loaded(
                suggestions: [],
                searchHistory: _searchHistory,
                source: _currentSource,
                isGoogleEnabled: isGoogleEnabled,
                isOpenMapEnabled: isOpenMapEnabled,
              ));
              return;
            }
          } else if (_currentSource == SearchSource.osm && !isOpenMapEnabled) {
            if (isGoogleEnabled) {
              _currentSource = SearchSource.google;
            } else {
              // Both disabled? Return empty
              emit(SearchState.loaded(
                suggestions: [],
                searchHistory: _searchHistory,
                source: _currentSource,
                isGoogleEnabled: isGoogleEnabled,
                isOpenMapEnabled: isOpenMapEnabled,
              ));
              return;
            }
          }

          emit(SearchState.loading(
            isGoogleEnabled: isGoogleEnabled,
            isOpenMapEnabled: isOpenMapEnabled,
          ));

          var results = await searchRepostiory.placeSearchFromQuery(query,
              source: _currentSource);

          // Automatic fallback from Google to OSM if there's an error AND OSM is enabled
          if (results.isLeft() &&
              _currentSource == SearchSource.google &&
              isOpenMapEnabled) {
            _currentSource = SearchSource.osm;
            results = await searchRepostiory.placeSearchFromQuery(query,
                source: _currentSource);
          }

          results.fold((error) {
            emit(SearchState.loaded(
              suggestions: [],
              searchHistory: _searchHistory,
              source: _currentSource,
              isGoogleEnabled: isGoogleEnabled,
              isOpenMapEnabled: isOpenMapEnabled,
            ));
          }, (data) {
            if (!emit.isDone) {
              emit(SearchState.loaded(
                suggestions: data,
                searchHistory: _searchHistory,
                source: _currentSource,
                isGoogleEnabled: isGoogleEnabled,
                isOpenMapEnabled: isOpenMapEnabled,
              ));
            }
          });
        },
        selectSuggestion: (place) async {
          final placeItem = _searchHistory.firstWhereOrNull(
              (e) => e.formattedAddress == place.formattedAddress);
          if (placeItem == null) {
            _searchHistory.insert(0, place);
            if (_searchHistory.length > 5) _searchHistory.removeLast();
            await localStorage.setString(
              GlobalLocalStorageKeys.SEARCH_HISTORY,
              jsonEncode(
                _searchHistory,
              ),
            );
            emit(
              SearchState.loaded(
                suggestions: [],
                searchHistory: _searchHistory,
                source: _currentSource,
                isGoogleEnabled: isGoogleEnabled,
                isOpenMapEnabled: isOpenMapEnabled,
              ),
            );
          }
        },
        loadSearchHistory: () async {
          final searchHistoryString = localStorage.getString(
            GlobalLocalStorageKeys.SEARCH_HISTORY,
          );
          if (searchHistoryString != null) {
            _searchHistory = (jsonDecode(searchHistoryString) as List<dynamic>)
                .map(
                  (e) => Place.fromJson(e),
                )
                .toList();
          }
          emit(
            SearchState.loaded(
              suggestions: [],
              searchHistory: _searchHistory,
              source: _currentSource,
              isGoogleEnabled: isGoogleEnabled,
              isOpenMapEnabled: isOpenMapEnabled,
            ),
          );
        },
        clearSearchHistory: () async {
          await localStorage.removeKey(
            GlobalLocalStorageKeys.SEARCH_HISTORY,
          );
          _searchHistory = [];
          emit(
            SearchState.loaded(
              suggestions: [],
              searchHistory: _searchHistory,
              source: _currentSource,
              isGoogleEnabled: isGoogleEnabled,
              isOpenMapEnabled: isOpenMapEnabled,
            ),
          );
        },
        changeSource: (source) async {
          // Only change if the target source is enabled
          if ((source == SearchSource.google && isGoogleEnabled) ||
              (source == SearchSource.osm && isOpenMapEnabled)) {
            _currentSource = source;
            if (_lastQuery.isNotEmpty) {
              add(SearchEvent.queryChanged(_lastQuery));
            } else {
              emit(SearchState.loaded(
                suggestions: [],
                searchHistory: _searchHistory,
                source: _currentSource,
                isGoogleEnabled: isGoogleEnabled,
                isOpenMapEnabled: isOpenMapEnabled,
              ));
            }
          }
        },
        updateConfig: (isGoogle, isOpenMap) async {
          if (isGoogle != null) isGoogleEnabled = isGoogle;
          if (isOpenMap != null) isOpenMapEnabled = isOpenMap;

          // If current source becomes disabled, switch to the other if available
          if (_currentSource == SearchSource.google && !isGoogleEnabled) {
            if (isOpenMapEnabled) _currentSource = SearchSource.osm;
          } else if (_currentSource == SearchSource.osm && !isOpenMapEnabled) {
            if (isGoogleEnabled) _currentSource = SearchSource.google;
          }

          if (_lastQuery.isNotEmpty) {
            add(SearchEvent.queryChanged(_lastQuery));
          } else {
            emit(SearchState.loaded(
              suggestions: [],
              searchHistory: _searchHistory,
              source: _currentSource,
              isGoogleEnabled: isGoogleEnabled,
              isOpenMapEnabled: isOpenMapEnabled,
            ));
          }
        },
      );
    });
  }
}
