enum ProofType {
  aadhar,
  drivingLicense;

  String toJson() {
    switch (this) {
      case ProofType.aadhar:
        return "aadhar";
      case ProofType.drivingLicense:
        return "driving_license";
    }
  }

    String toName() {
    switch (this) {
      case ProofType.aadhar:
        return 'Aadhaar Card';
      case ProofType.drivingLicense:
        return 'Driving License';
    }
  }


  static ProofType fromJson(String value) {
    switch (value) {
      case "aadhar":
        return ProofType.aadhar;
      case "driving_license":
        return ProofType.drivingLicense;
      default:
        throw ArgumentError("Invalid proof type: $value");
    }
  }

  String get placeholder {
    switch (this) {
      case ProofType.aadhar:
        return 'XXXX XXXX XXXX';
      case ProofType.drivingLicense:
        return 'XX-YY-XXXXXXXXXXX';
    }
  }
}
