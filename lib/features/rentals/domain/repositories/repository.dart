import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/rentals/data/models/rental_model.dart';

abstract class RentalRepository{
  Future<Either<String,List<RentalModel>>> fetchRentalHistory();
  Future<Either<String, bool>> addRentalDispute(
    String rentalId,
    String dispute,
  );
}