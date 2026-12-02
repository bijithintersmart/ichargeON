import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ichargeon/features/home/data/datasources/remotedatasource.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';
import 'package:ichargeon/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;
  HomeRepositoryImpl({required this.homeRemoteDatasource});
  @override
  Future<Either<String, HomeData>> fetchHomeData(LatLng latLng,
      {bool forceRefresh = false}) async {
    final result = await homeRemoteDatasource.fetchHomeData(latLng);
    return result;
  }
}
