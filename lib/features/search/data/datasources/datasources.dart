import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ichargeon/containers.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';
import 'package:ichargeon/features/search/domain/repositories/repository.dart';

class SearchRemoteDataSource extends SearchRepostiory {
  final ApiClient _googleClient =
      ApiClient(customBaseUrl: "https://places.googleapis.com/v1/");
  final ApiClient _osmClient =
      ApiClient(customBaseUrl: "https://nominatim.openstreetmap.org/");
  final ApiClient client = locator();
  CancelToken? _osmCancelToken;

  @override
  Future<Either<String, List<Place>>> placeSearchFromQuery(String query,
      {SearchSource source = SearchSource.google}) async {
    List<Place> places = [];
    try {
      if (source == SearchSource.google) {
        final placeFormat =
            'places.displayName,places.formattedAddress,places.priceLevel,places.location';
        final header = {
          'X-Goog-Api-Key': dotenv.get(AppStringsConstants.googleApiKey),
          'X-Goog-FieldMask': placeFormat,
        };
        _googleClient.updateHeaders(header);
        var res = await _googleClient.post('places:searchText', data: {
          "textQuery": query,
        });
        AppLogger.logInfo("place:${res.data}");
        List<dynamic> result = res.data['places'] ?? [];
        if (result.isNotEmpty) {
          result.map((e) => places.add(Place.fromJson(e))).toList();
          AppLogger.logDebug('length:${places.length}');
        }
      }
      if (source == SearchSource.server) {
        var response =
            await client.get(ApiEndPoints.search, queryParams: {"q": query});
        final res = response.data;
        AppLogger.logInfo("server:$res");
        List<dynamic> result = res['data'] ?? [];
        if (result.isNotEmpty) {
          for (var item in result) {
            places.add(Place(
              formattedAddress: item['address'] ?? "",
              location: Location(
                latitude: double.parse(item['latitude']),
                longitude: double.parse(item['longitude']),
              ),
              displayName: DisplayName(
                text: item['name'] ?? "",
                languageCode: "en",
              ),
            ));
          }
          AppLogger.logDebug('osm length:${places.length}');
        }
      } else {
        final header = {
          'User-Agent': 'place-search-app/1.0 (contact@yourdomain.com)',
          'Accept': 'application/json',
        };

        // Cancel previous request if any
        _osmCancelToken?.cancel("New OSM request initiated");
        _osmCancelToken = CancelToken();

        _osmClient.updateHeaders(header);
        var res = await _osmClient.get(
          'search',
          queryParams: {
            'q': query,
            'format': 'json',
            'limit': 10,
          },
          cancelToken: _osmCancelToken,
        );
        AppLogger.logInfo("osm_place:${res.data}");
        List<dynamic> result = res.data ?? [];
        if (result.isNotEmpty) {
          for (var item in result) {
            places.add(Place(
              formattedAddress: item['display_name'] ?? "",
              location: Location(
                latitude: double.parse(item['lat']),
                longitude: double.parse(item['lon']),
              ),
              displayName: DisplayName(
                text: item['name'] ?? "",
                languageCode: "en",
              ),
            ));
          }
          AppLogger.logDebug('osm length:${places.length}');
        }
      }
    } on DioException catch (e) {
      if (CancelToken.isCancel(e)) {
        AppLogger.logInfo("Request canceled: ${e.message}");
        return const Right([]);
      }
      return Left(e.response?.data?['message'] ??
          getMessageFromResCode(e.response?.statusCode ?? 800));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(800));
    }
    return Right(places);
  }
}
