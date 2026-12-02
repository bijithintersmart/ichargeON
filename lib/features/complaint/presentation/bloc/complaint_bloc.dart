import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/complaint/data/models/complaint_model/complaint_model.dart';
import 'package:ichargeon/features/complaint/domain/repositories/repository.dart';

part 'complaint_event.dart';
part 'complaint_state.dart';
part 'complaint_bloc.freezed.dart';

class ComplaintBloc extends Bloc<ComplaintEvent, ComplaintState> {
  final ComplaintRepository repository;
  ComplaintModel? complaint;
  ComplaintBloc({required this.repository}) : super(_ComplaintState()) {
    on<ComplaintEvent>((event, emit) async {
      await event.when(
        getComplaint: () async {
          emit(state.copyWith(isLoading: true));
          final result = await repository.getComplaint();
          await result.fold(
            (error) async =>
                emit(state.copyWith(error: error, isLoading: false)),
            (complaintData) async {
              complaint = complaintData;
              emit(state.copyWith(complaint: complaint, isLoading: false));
            },
          );
        },
        submitComplaint: (title, description, issueType, attachment) async {
          final result = await repository.submitComplaint(
            title: title,
            description: description,
            issueType: issueType,
            attachment: attachment,
          );
          EasyLoading.dismiss();
          result.fold(
            (error) async =>
                emit(state.copyWith(error: error, isLoading: false)),
            (complaintStatus) async {
              if (complaintStatus) {
                add(ComplaintEvent.getComplaint());
                scaffoldToast('Complaint Submitted Successfully');
              }
              emit(state.copyWith(complaint: complaint, isLoading: false));
            },
          );
        },
        // getComplaintHistoryDetails: (complaintId) async {
        // emit(state.copyWith(isLoading: true));
        // final result = await repository.getComplaintHistoryDetails(complaintId);
        // await result.fold(
        //   (error) async => emit(state.copyWith(error: error)),
        //   (complaintHistory) async {
        //     complaintHistoryDetails = complaintHistory;
        //     emit(state.copyWith(
        //         historyDetails: complaintHistoryDetails,
        //         complaint: complaint,
        //         isLoading: false));
        //   },
        // );
        // }
      );
    });
  }
}
