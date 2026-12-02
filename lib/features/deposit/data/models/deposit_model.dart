import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

part 'deposit_model.g.dart';

@JsonSerializable()
class DepositHistory {
  final int id;
  @JsonKey(name: 'deposit_amount')
  final String depositAmount;
  @JsonKey(name: 'outstanding_amount')
  final String outstandingAmount;
  final String status;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  final List<Transaction> transactions;

  DepositHistory({
    required this.id,
    required this.depositAmount,
    required this.outstandingAmount,
    required this.status,
    required this.createdAt,
    required this.transactions,
  });

  static final DepositHistory empty = DepositHistory(
    id: 0,
    depositAmount: "0",
    outstandingAmount: "0",
    status: "pending",
    createdAt: DateTime.now(),
    transactions: const [],
  );
  
  factory DepositHistory.fromJson(Map<String, dynamic> json) =>
      _$DepositHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$DepositHistoryToJson(this);
}

@JsonSerializable()
class Transaction {
  final int id;
  final String amount;
  @JsonKey(name: 'type')
  final DepositType type;
  @JsonKey(name: 'transfer_status')
  final TransferStatus? transferStatus;
  @JsonKey(name: 'transaction_date')
  final String createdAt;

  Transaction({
    required this.id,
    required this.amount,
    required this.type,
    this.transferStatus,
    required this.createdAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionToJson(this);
}

enum TransferStatus {
  @JsonValue('success')
  success,
  @JsonValue('pending')
  pending,
  @JsonValue('failed')
  failed,
}

enum DepositType {
  @JsonValue('deposit')
  deposit,
  @JsonValue('withdraw')
  withdraw,
}

extension TransferStatusExtension on TransferStatus {
  static TransferStatus? fromString(String? value) {
    return TransferStatus.values.firstWhereOrNull((e) => e.name == value);
  }

  String toJson() {
    return name;
  }
}

extension DepositStatusExtension on DepositType {
  static DepositType? fromString(String? value) {
    return DepositType.values.firstWhereOrNull((e) => e.name == value);
  }

  String toJson() {
    return name;
  }
}
