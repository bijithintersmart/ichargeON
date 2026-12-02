import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ichargeon/features/complaint/data/models/complaint_model/complaint_model.dart';

abstract class ComplaintRepository {
  Future<Either<String, ComplaintModel>> getComplaint();
  Future<Either<String, bool>> submitComplaint({
    required String title,
    required String description,
    required String issueType,
    File? attachment,
  });
  // Future<Either<String, ComplaintHistoryDetails>> getComplaintHistoryDetails(String complaintId);
}
