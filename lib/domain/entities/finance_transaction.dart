enum TransactionType { expense }

class FinanceTransaction {
  const FinanceTransaction({
    required this.id,
    required this.type,
    required this.description,
    required this.category,
    required this.date,
    required this.amount,
    this.categoryId,
    this.competenceId,
    this.competenceMonth,
    this.paymentTypeId,
    this.paymentType,
    this.dueDate,
    this.paymentDate,
    this.paidAmount,
  });

  /// Empty means this transaction has not been saved in APEX yet.
  final String id;
  final TransactionType type;
  final String description;
  final String category;
  final DateTime date;
  final double amount;
  final int? categoryId;
  final int? competenceId;
  final DateTime? competenceMonth;
  final int? paymentTypeId;
  final String? paymentType;
  final DateTime? dueDate;
  final DateTime? paymentDate;
  final double? paidAmount;

  double get effectiveAmount => paidAmount ?? amount;
}
