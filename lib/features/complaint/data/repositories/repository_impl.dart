import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/complaint/data/datasources/remotedatasources.dart';
import 'package:ichargeon/features/complaint/data/models/complaint_model/complaint_model.dart';
import 'package:ichargeon/features/complaint/domain/repositories/repository.dart';

class ComplaintRepositoryImpl extends ComplaintRepository {
  final ComplaintRemoteDataSource _complaintRemoteDataSource;

  ComplaintRepositoryImpl(this._complaintRemoteDataSource);
  @override
  Future<Either<String, ComplaintModel>> getComplaint() async {
    return await _complaintRemoteDataSource.getComplaint();
  }

  // @override
  // Future<Either<String, ComplaintHistoryDetails>> getComplaintHistoryDetails(
  //     String complaintId) async {
  //   return await _complaintRemoteDataSource
  //       .getComplaintHistoryDetails(complaintId);
  // }

  @override
  Future<Either<String, bool>> submitComplaint({
    required String title,
    required String description,
    required String issueType,
    File? attachment,
  }) async {
    return await _complaintRemoteDataSource.submitComplaint(
      title: title,
      description: description,
      issueType: issueType,
      attachment: attachment,
    );
  }
}
