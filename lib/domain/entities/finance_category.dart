import 'package:flutter/material.dart';
import 'finance_transaction.dart';

class FinanceCategory {
  const FinanceCategory({
    required this.id,
    required this.name,
    required this.type,
    required this.emoji,
    required this.color,
    this.active = true,
  });

  final int? id;
  final String name;
  final TransactionType type;
  final String emoji;
  final Color color;
  final bool active;
}
