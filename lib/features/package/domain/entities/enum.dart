import 'package:freezed_annotation/freezed_annotation.dart';

// enum PackageType {
//   @JsonValue("hourly")
//   hourly,
//   @JsonValue("weekly")
//   weekly,
//   @JsonValue("monthly")
//   monthly,
//   @JsonValue("free")
//   free
// }
//
// extension PackageTypeExtention on PackageType {
//   String get toName {
//     switch (this) {
//       case PackageType.hourly:
//         return 'Hour';
//       case PackageType.weekly:
//         return 'Week';
//       case PackageType.monthly:
//         return 'Month';
//       case PackageType.free:
//         return 'Free';
//     }
//   }
// }

enum OrderType {
  @JsonValue('return')
  returnOrder,
  @JsonValue("rental")
  rentalOrder
}

extension OrderTypeExtention on OrderType {
  String get value {
    switch (this) {
      case OrderType.returnOrder:
        return 'return';
      case OrderType.rentalOrder:
        return 'rental';
    }
  }
}
