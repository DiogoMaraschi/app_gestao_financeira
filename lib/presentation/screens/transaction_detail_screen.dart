import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';

class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key, required this.transactionId});

  final String transactionId;

  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder: (context, state, _) {
      final matches = state.transactions.where(
        (item) => item.id == transactionId,
      );
      if (matches.isEmpty) {
        return Scaffold(
          appBar: AppBar(title: const Text('Despesa')),
          body: const Center(child: Text('Esta despesa não está disponível.')),
        );
      }
      final transaction = matches.first;
      return Scaffold(
        appBar: AppBar(title: const Text('Detalhes da despesa')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppCard(
              child: Column(
                children: [
                  const Text('🧾', style: TextStyle(fontSize: 46)),
                  Text(
                    transaction.description,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    money(transaction.effectiveAmount, state.currencyCode),
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.expense,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            AppCard(
              child: Column(
                children: [
                  _detail('Categoria', transaction.category),
                  _detail(
                    'Competência',
                    monthLabel(transaction.competenceMonth ?? transaction.date),
                  ),
                  if (transaction.dueDate != null)
                    _detail('Vencimento', dateLabel(transaction.dueDate!)),
                  if (transaction.paymentType != null)
                    _detail('Forma de pagamento', transaction.paymentType!),
                  if (transaction.paymentDate != null)
                    _detail('Pago em', dateLabel(transaction.paymentDate!)),
                  if (transaction.paidAmount != null)
                    _detail(
                      'Valor pago',
                      money(transaction.paidAmount!, state.currencyCode),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(
      children: [
        Expanded(
          child: Text(label, style: const TextStyle(color: AppColors.muted)),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}
