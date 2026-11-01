import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';
import 'add_transaction_screen.dart';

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
        appBar: AppBar(
          title: const Text('Detalhes da despesa'),
          actions: [
            IconButton(
              tooltip: 'Editar despesa',
              onPressed: () => _editTransaction(context, transaction),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Excluir despesa',
              onPressed:
                  () => _deleteTransaction(context, state, transaction.id),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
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

  Future<void> _editTransaction(
    BuildContext context,
    FinanceTransaction transaction,
  ) async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => AddTransactionScreen(transaction: transaction),
      ),
    );
  }

  Future<void> _deleteTransaction(
    BuildContext context,
    FinanceController state,
    String id,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Excluir despesa?'),
            content: const Text(
              'Deseja excluir esta despesa?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancelar'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Excluir'),
              ),
            ],
          ),
    );
    if (confirmed != true || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      await state.removeTransaction(id);
      if (!context.mounted) return;
      Navigator.pop(context);
      messenger.showSnackBar(
        const SnackBar(content: Text('Despesa excluída.')),
      );
    } catch (error, stackTrace) {
      debugPrint('Falha ao excluir despesa $id: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!context.mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Não foi possível excluir: $error')),
      );
    }
  }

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
