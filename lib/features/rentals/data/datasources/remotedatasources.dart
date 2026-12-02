import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/rentals/data/models/rental_model.dart';
import 'package:ichargeon/features/rentals/domain/repositories/repository.dart';

class RentalRemoteDataSource extends RentalRepository {
  final ApiClient client;
  RentalRemoteDataSource({required this.client});
  @override
  Future<Either<String, List<RentalModel>>> fetchRentalHistory() async {
    List<RentalModel> rentalHistory = [];
    try {
      var response = await client.get(ApiEndPoints.rentalHistory);
      final data = response.data;
      if (response.statusCode == 200) {
        if (data['status']) {
          data['data']['rentals_history']
              .map((e) => rentalHistory.add(RentalModel.fromJson(e)))
              .toList();
          return Right(rentalHistory);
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
    return Right(rentalHistory);
  }
  
  @override
  Future<Either<String, bool>> addRentalDispute(
      String rentalId, String dispute) async {
    try {
      var response = await client.post(ApiEndPoints.addDispute, data: {
        'rental_id': rentalId,
        'dispute': dispute,
      });
      final data = response.data;
      if (response.statusCode == 200) {
        if (data['status']) {
          return Right(true);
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
    return Right(false);
  }
}
