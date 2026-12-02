import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
// import 'package:ichargeon/features/complaint/data/models/complaint_history_model.dart';
import 'package:ichargeon/features/complaint/data/models/complaint_model/complaint_model.dart';
import 'package:ichargeon/features/complaint/data/models/ticket_model/ticket_model.dart';
import 'package:ichargeon/features/complaint/domain/entities/enum.dart';
import 'package:ichargeon/features/complaint/domain/repositories/repository.dart';

class ComplaintRemoteDataSource extends ComplaintRepository {
  final ApiClient client;
  List<IssueType> issueTypes = getIssueType();
  ComplaintRemoteDataSource({required this.client});
  @override
  Future<Either<String, ComplaintModel>> getComplaint() async {
    List<TicketModel> tickets = [];
    try {
      final res = await client.get(ApiEndPoints.complaints);
      if (res.statusCode == 200) {
        (res.data['data']?['complaints'] ?? [])
            .map((e) => tickets.add(TicketModel.fromJson(e)))
            .toList();
      }
    } on DioException catch (e) {
      AppLogger.logInfo("info debug ds");

      return Left(getMessageFromResCode(e.response?.statusCode ?? 500));
    } catch (e, stackTrace) {
      checkExceptionType(e, stackTrace: stackTrace);
      return Left(getMessageFromResCode(500));
    }
    AppLogger.logInfo("info");
    return Right(ComplaintModel(tickets: tickets, issueTypes: issueTypes));
  }

  // @override
  // Future<Either<String, ComplaintHistoryDetails>> getComplaintHistoryDetails(
  //   String complaintId,
  // ) async {
  //   try {
  //     final res = await client.get("${ApiEndPoints.complaints}/$complaintId");
  //     if (res.statusCode == 200) {
  //       return Right(ComplaintModel(tickets: tickets, issueTypes: issueTypes));
  //     }
  //   } on DioException catch (e) {
  //     return Left(getMessageFromResCode(e.response?.statusCode ?? 500));
  //   } catch (e, stackTrace) {
  //     checkExceptionType(e, stackTrace: stackTrace);
  //     return Left(getMessageFromResCode(500));
  //   }
  //   return Left(getMessageFromResCode(500));
  // }

  @override
  Future<Either<String, bool>> submitComplaint(
      {required String title,
      required String description,
      required String issueType,
      File? attachment}) async {
    try {
      MultipartFile multi;
      var body = FormData.fromMap({
        "title": title,
        "description": description,
        "issue_type": issueType,
      });
      if (attachment != null) {
        multi = await MultipartFile.fromFile(
          attachment.path,
          filename: attachment.path.split('/').last,
        );
        body.files.add(MapEntry("attachment", multi));
      }

      final res = await client.post(ApiEndPoints.complaints, data: body);
      if (res.statusCode == 201) {
        return Right(true);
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
