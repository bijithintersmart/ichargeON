import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/rentals/data/datasources/remotedatasources.dart';
import 'package:ichargeon/features/rentals/data/models/rental_model.dart';
import 'package:ichargeon/features/rentals/domain/repositories/repository.dart';

class RentalRepositoryImpl extends RentalRepository{
  final RentalRemoteDataSource remoteDataSource;
  RentalRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<String, List<RentalModel>>> fetchRentalHistory() async{
  return await remoteDataSource.fetchRentalHistory();
  }
  
  @override
  Future<Either<String, bool>> addRentalDispute(
      String rentalId, String dispute) async {
    return await remoteDataSource.addRentalDispute(
      rentalId,
      dispute,
    );
  }
}