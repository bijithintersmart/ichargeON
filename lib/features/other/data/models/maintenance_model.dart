import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';

part 'maintenance_model.g.dart';

@JsonSerializable()
class MaintenanceModel {
  @JsonKey(name: 'reason')
  final String reason;

  @JsonKey(name: 'maintenance_status')
  final bool maintenanceStatus;

  @JsonKey(
    name: 'estimate_date',
    fromJson: _parseEstimateDate,
    toJson: _formatEstimateDate,
  )
  final DateTime? estimateData;

  @JsonKey(name: 'app_version')
  final String appVersion;

  @JsonKey(name: 'force_update')
  final bool forceUpdate;

  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'footer')
  final String footer;
  MaintenanceModel({
    this.reason = '',
    this.estimateData,
    this.maintenanceStatus = false,
    this.appVersion = '1.0.0',
    this.forceUpdate = false,
    this.title = '',
    this.footer = '',
  });

  /// Getter to return formatted string like "09/04/2025"
  String get formattedEstimateDate {
    if (estimateData == null) return '';
    return DateFormat('dd/MM/yyyy').format(estimateData!);
  }

  factory MaintenanceModel.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$MaintenanceModelToJson(this);

  // Parsing from "09/04/2025" to DateTime
  static DateTime? _parseEstimateDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;
    try {
      return DateFormat('dd/MM/yyyy').parseStrict(dateStr);
    } catch (e) {
      return null;
    }
  }

  // Formatting DateTime to "09/04/2025"
  static String? _formatEstimateDate(DateTime? date) {
    if (date == null) return null;
    return DateFormat('dd/MM/yyyy').format(date);
  }
}
