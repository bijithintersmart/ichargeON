import 'package:dartz/dartz.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/debouncer.dart';
import 'package:ichargeon/features/search/data/datasources/datasources.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';
import 'package:ichargeon/features/search/domain/repositories/repository.dart';

class SearchRepositoryImpl extends SearchRepostiory {
  final SearchRemoteDataSource searchRemoteDataSource;
  final _debouncer = Debouncer(milliseconds: 500);

  SearchRepositoryImpl({required this.searchRemoteDataSource});
  @override
  Future<Either<String, List<Place>>> placeSearchFromQuery(String query,
      {SearchSource source = SearchSource.google}) async {
    return await _debouncer.run(() async {
      final results = await searchRemoteDataSource.placeSearchFromQuery(query,
          source: source);
      AppLogger.logInfo("Prediction info: $results");
      return results;
    });
  }
}
