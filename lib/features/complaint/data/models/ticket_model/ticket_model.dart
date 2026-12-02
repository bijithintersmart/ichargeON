import 'package:json_annotation/json_annotation.dart';

part 'ticket_model.g.dart';

@JsonSerializable()
class TicketModel {
  final int id;
  final String title;
  final String description;
  @JsonKey(name: 'issue_type')
  final String issueType;
  final String? attachment;
  @JsonKey(name: 'ticket_no')
  final String ticketNo;
  final String status;
  @JsonKey(name: 'createdAt')
  final DateTime createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;
  final String? imageUrl;

  TicketModel({
    required this.id,
    required this.title,
    required this.description,
    required this.issueType,
    this.attachment,
    required this.ticketNo,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) =>
      _$TicketModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketModelToJson(this);
}
