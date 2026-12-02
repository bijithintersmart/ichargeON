import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';

enum SearchSource { google, osm, server }

abstract class SearchRepostiory {
  Future<Either<String, List<Place>>> placeSearchFromQuery(String query,
      {SearchSource source = SearchSource.google});
}