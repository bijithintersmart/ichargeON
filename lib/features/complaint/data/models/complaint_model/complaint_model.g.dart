// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaint_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComplaintModel _$ComplaintModelFromJson(Map<String, dynamic> json) =>
    ComplaintModel(
      issueTypes: json['issueTypes'] == null
          ? []
          : ComplaintModel._issueTypesFromJson(json['issueTypes'] as List),
      tickets: (json['tickets'] as List<dynamic>)
          .map((e) => TicketModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ComplaintModelToJson(ComplaintModel instance) =>
    <String, dynamic>{
      'issueTypes': ComplaintModel._issueTypesToJson(instance.issueTypes),
      'tickets': instance.tickets,
    };
