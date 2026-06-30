import 'package:flutter/material.dart';

enum TransactionType { sent, received, recharge, bill, cashback, failed }
enum TransactionStatus { success, pending, failed }

class TransactionModel {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final TransactionStatus status;
  final DateTime dateTime;
  final String? upiTransactionId;
  final String? note;
  final String? avatarUrl;
  final String receiverUpiId;

  TransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.status,
    required this.dateTime,
    required this.receiverUpiId,
    this.upiTransactionId,
    this.note,
    this.avatarUrl,
  });

  bool get isDebit =>
      type == TransactionType.sent ||
      type == TransactionType.recharge ||
      type == TransactionType.bill;

  bool get isCredit =>
      type == TransactionType.received || type == TransactionType.cashback;

  Color get statusColor {
    switch (status) {
      case TransactionStatus.success:
        return const Color(0xFF34A853);
      case TransactionStatus.pending:
        return const Color(0xFFFBBC04);
      case TransactionStatus.failed:
        return const Color(0xFFEA4335);
    }
  }

  IconData get typeIcon {
    switch (type) {
      case TransactionType.sent:
        return Icons.arrow_upward_rounded;
      case TransactionType.received:
        return Icons.arrow_downward_rounded;
      case TransactionType.recharge:
        return Icons.phone_android_rounded;
      case TransactionType.bill:
        return Icons.receipt_long_rounded;
      case TransactionType.cashback:
        return Icons.card_giftcard_rounded;
      case TransactionType.failed:
        return Icons.close_rounded;
    }
  }

  Color get typeColor {
    switch (type) {
      case TransactionType.sent:
        return const Color(0xFFEA4335);
      case TransactionType.received:
        return const Color(0xFF34A853);
      case TransactionType.recharge:
        return const Color(0xFF1A73E8);
      case TransactionType.bill:
        return const Color(0xFFFBBC04);
      case TransactionType.cashback:
        return const Color(0xFF34A853);
      case TransactionType.failed:
        return const Color(0xFF9E9E9E);
    }
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      amount: (json['amount'] as num).toDouble(),
      type: TransactionType.values
          .firstWhere((e) => e.name == json['type'], orElse: () => TransactionType.sent),
      status: TransactionStatus.values
          .firstWhere((e) => e.name == json['status'], orElse: () => TransactionStatus.success),
      dateTime: DateTime.parse(json['dateTime']),
      receiverUpiId: json['receiverUpiId'] ?? '',
      upiTransactionId: json['upiTransactionId'],
      note: json['note'],
      avatarUrl: json['avatarUrl'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'amount': amount,
        'type': type.name,
        'status': status.name,
        'dateTime': dateTime.toIso8601String(),
        'receiverUpiId': receiverUpiId,
        'upiTransactionId': upiTransactionId,
        'note': note,
        'avatarUrl': avatarUrl,
      };
}

class ContactModel {
  final String id;
  final String name;
  final String phone;
  final String upiId;
  final String? avatarUrl;
  final bool isRecent;
  final bool isFavorite;

  ContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.upiId,
    this.avatarUrl,
    this.isRecent = false,
    this.isFavorite = false,
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}
