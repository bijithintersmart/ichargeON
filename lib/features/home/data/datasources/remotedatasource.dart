import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';
import 'package:ichargeon/features/home/domain/repositories/home_repository.dart';

class HomeRemoteDatasource extends HomeRepository {
  final ApiClient client;
  HomeRemoteDatasource({required this.client});
  final GlobalLocalStorage localStorage = GlobalLocalStorage();

  @override
  Future<Either<String, HomeData>> fetchHomeData(LatLng latLng,
      {bool forceRefresh = false}) async {
    try {
      var response = await client.get(
        ApiEndPoints.home,
        queryParams: {
          'latitude': latLng.latitude,
          'longitude': latLng.longitude,
        },
        timeout: const Duration(seconds: 10),
        navigateOnTimeout: false,
        // The bloc already retries with backoff; don't stack Dio retries.
        retry: false,
      );
      final data = response.data;
      if (response.statusCode == 200) {
        if (data['status']) {
          final homeData = HomeData.fromJson(data['data']);
          if (homeData.userStatus?.userPreferredMethod != null) {
            localStorage.setString(GlobalLocalStorageKeys.VERIFICATION_CHOICE,
                homeData.userStatus?.userPreferredMethod ?? "");
          }
          return Right(homeData);
        } else {
          return Left(data?['message'] ??
              getMessageFromResCode(response.statusCode ?? 500));
        }
      }
    } on DioException catch (e) {
      return Left(getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    return Left(getMessageFromResCode(500));
  }
}
