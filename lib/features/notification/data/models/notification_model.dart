// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';

class NotificationData {
  final String? orderId;
  final double? amount;
  final String? type;
  final DateTime? orderTime;
  final int? rentalHours;
  final String? powerBankModel;
  final String? locationName;
  final String? stationId;

  const NotificationData({
    this.orderId,
    this.amount,
    this.type,
    this.orderTime,
    this.rentalHours,
    this.powerBankModel,
    this.locationName,
    this.stationId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'order_id': orderId,
      'amount': amount,
      'type': type,
      'order_time': orderTime?.millisecondsSinceEpoch,
      'rental_hours': rentalHours,
      'powerBankModel': powerBankModel,
      'location': locationName,
      'station_id': stationId,
    };
  }

  factory NotificationData.fromMap(Map<String, dynamic> map) {
    return NotificationData(
      orderId: map['orderId'] != null ? map['orderId'] as String : null,
      amount: map['amount'] != null ? map['amount'] as double : null,
      type: map['type'] != null ? map['type'] as String : null,
      orderTime: map['orderTime'] != null ? DateTime.fromMillisecondsSinceEpoch(map['orderTime'] as int) : null,
      rentalHours: map['rentalHours'] != null ? map['rentalHours'] as int : null,
      powerBankModel: map['powerBankModel'] != null ? map['powerBankModel'] as String : null,
      locationName: map['locationName'] != null ? map['locationName'] as String : null,
      stationId: map['stationId'] != null ? map['stationId'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationData.fromJson(String source) => NotificationData.fromMap(json.decode(source) as Map<String, dynamic>);
}

class NotificationConfig {
  final String title;
  final String message;
  final IconData icon;
  final Color iconColor;
  final Color accentColor;

  const NotificationConfig({
    required this.title,
    required this.message,
    required this.icon,
    required this.iconColor,
    required this.accentColor,
  });
}
