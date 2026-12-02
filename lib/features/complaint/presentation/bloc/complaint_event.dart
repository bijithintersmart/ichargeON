part of 'complaint_bloc.dart';

@freezed
class ComplaintEvent with _$ComplaintEvent {
  const factory ComplaintEvent.getComplaint() = _GetComplaint;
  const factory ComplaintEvent.submitComplaint({
    required String title,
    required String description,
    required String issueType,
    File? attachment,
  }) = _SubmitComplaint;
  // const factory ComplaintEvent.getComplaintHistoryDetails({required String complaintId}) = _GetComplaintHistoryDetails;
}
