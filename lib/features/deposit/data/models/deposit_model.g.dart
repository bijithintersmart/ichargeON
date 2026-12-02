// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositHistory _$DepositHistoryFromJson(Map<String, dynamic> json) =>
    DepositHistory(
      id: (json['id'] as num).toInt(),
      depositAmount: json['deposit_amount'] as String,
      outstandingAmount: json['outstanding_amount'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DepositHistoryToJson(DepositHistory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deposit_amount': instance.depositAmount,
      'outstanding_amount': instance.outstandingAmount,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
      'transactions': instance.transactions,
    };

Transaction _$TransactionFromJson(Map<String, dynamic> json) => Transaction(
      id: (json['id'] as num).toInt(),
      amount: json['amount'] as String,
      type: $enumDecode(_$DepositTypeEnumMap, json['type']),
      transferStatus:
          $enumDecodeNullable(_$TransferStatusEnumMap, json['transfer_status']),
      createdAt: json['transaction_date'] as String,
    );

Map<String, dynamic> _$TransactionToJson(Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'type': _$DepositTypeEnumMap[instance.type]!,
      'transfer_status': _$TransferStatusEnumMap[instance.transferStatus],
      'transaction_date': instance.createdAt,
    };

const _$DepositTypeEnumMap = {
  DepositType.deposit: 'deposit',
  DepositType.withdraw: 'withdraw',
};

const _$TransferStatusEnumMap = {
  TransferStatus.success: 'success',
  TransferStatus.pending: 'pending',
  TransferStatus.failed: 'failed',
};
