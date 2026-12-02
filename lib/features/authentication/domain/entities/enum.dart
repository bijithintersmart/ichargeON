import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum( alwaysCreate: true)
enum KycStatus {
  @JsonValue("pending")
  PENDING,
  @JsonValue("rejected")
  REJECTED,
  @JsonValue("verified")
  VERIFIED,
  @JsonValue("privileged")
  PRIVILEGED
}

extension KycStatusExtension on KycStatus {
  String get stringValue {
    switch (this) {
      case KycStatus.PENDING:
        return "pending";
      case KycStatus.REJECTED:
        return "rejected";
      case KycStatus.VERIFIED:
        return "verified";
      case KycStatus.PRIVILEGED:
        return "privileged";
    }
  }

  static KycStatus fromString(String value) {
    switch (value) {
      case "pending":
        return KycStatus.PENDING;
      case "rejected":
        return KycStatus.REJECTED;
      case "verified":
        return KycStatus.VERIFIED;
      case "privileged":
        return KycStatus.PRIVILEGED;
      default:
        throw ArgumentError("Invalid category type: $value");
    }
  }
  
  bool get isVerified => this == KycStatus.VERIFIED;
  bool get isRejected => this == KycStatus.REJECTED;
  bool get isPending => this == KycStatus.PENDING;
  bool get isPrivileged => this == KycStatus.PRIVILEGED;
  
}
