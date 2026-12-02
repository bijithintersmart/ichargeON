enum HomeCardCategory { notification, ongoing, completed, markDispute }

extension HomeCardCategoryExtension on HomeCardCategory {
  String toStr() {
    switch (this) {
      case HomeCardCategory.notification:
        return "Notification";
      case HomeCardCategory.ongoing:
        return "Ongoing";
      case HomeCardCategory.completed:
        return "Completed";
      case HomeCardCategory.markDispute:
        return "Mark Dispute";
    }
  }

  bool get isOngoing => this == HomeCardCategory.ongoing;

  bool get isNotification => this == HomeCardCategory.notification;

  bool get isCompleted => this == HomeCardCategory.completed;

  bool get isMarkDispute => this == HomeCardCategory.markDispute;

  static HomeCardCategory? fromString(String value) {
    switch (value.toLowerCase()) {
      case "notification":
        return HomeCardCategory.notification;
      case "ongoing":
        return HomeCardCategory.ongoing;
      case "completed":
        return HomeCardCategory.completed;
      case "mark dispute":
      case "markDispute":
        return HomeCardCategory.markDispute;
      default:
        return null;
    }
  }
}
