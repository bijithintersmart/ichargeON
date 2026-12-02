import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';

abstract class HomeRepository {
  Future<Either<String, HomeData>> fetchHomeData(
    LatLng latLng, {
    bool forceRefresh = false,
  });
}
