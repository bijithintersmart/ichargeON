import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ichargeon/features/complaint/data/models/ticket_model/ticket_model.dart';
import 'package:ichargeon/features/complaint/domain/entities/enum.dart';
import 'package:json_annotation/json_annotation.dart';

part 'complaint_model.g.dart';

@JsonSerializable()
class ComplaintModel {
  @JsonKey(fromJson: _issueTypesFromJson, toJson: _issueTypesToJson,defaultValue: [])
  final List<IssueType> issueTypes;
  final List<TicketModel> tickets;

  ComplaintModel({
    required this.issueTypes,
    required this.tickets,
  });

  factory ComplaintModel.fromJson(Map<String, dynamic> json) =>
      _$ComplaintModelFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintModelToJson(this);

  static List<IssueType> _issueTypesFromJson(List<dynamic> jsonList) {
    return jsonList
        .map((e) => IssueTypeExtension.fromString(e as String))
        .toList();
  }

  static List<String> _issueTypesToJson(List<IssueType> issueTypes) {
    return issueTypes.map((e) => e.toJson()).toList();
  }
}