enum UserRole {
  corporate,
  individual,
}

extension UserRoleExtension on UserRole {
  String get name {
    switch (this) {
      case UserRole.corporate:
        return 'corporate';
      case UserRole.individual:
        return 'individual';
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.corporate:
        return 'Corporate User';
      case UserRole.individual:
        return 'Individual User';
    }
  }

  bool get isCorporate => this == UserRole.corporate;
  bool get isIndividual => this == UserRole.individual;

  static UserRole fromString(String value) {
    switch (value.toLowerCase()) {
      case 'corporate':
        return UserRole.corporate;
      case 'individual':
      case 'location':
      default:
        return UserRole.individual;
    }
  }
}
