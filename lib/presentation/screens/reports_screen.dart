import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder: (context, state, _) {
      final totals = <String, double>{};
      for (final tx in state.monthTransactions.where(
        (tx) => tx.type == TransactionType.expense,
      )) {
        totals[tx.category] = (totals[tx.category] ?? 0) + tx.effectiveAmount;
      }
      final maxCategory =
          totals.isEmpty
              ? '—'
              : totals.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Relatórios'),
          actions: [
            IconButton(
              tooltip: 'Mês anterior',
              onPressed:
                  () => state.selectMonth(
                    DateTime(
                      state.selectedMonth.year,
                      state.selectedMonth.month - 1,
                    ),
                  ),
              icon: const Icon(Icons.chevron_left),
            ),
            Center(child: Text(monthLabel(state.selectedMonth))),
            IconButton(
              tooltip: 'Próximo mês',
              onPressed:
                  () => state.selectMonth(
                    DateTime(
                      state.selectedMonth.year,
                      state.selectedMonth.month + 1,
                    ),
                  ),
              icon: const Icon(Icons.chevron_right),
            ),
            const SizedBox(width: 6),
          ],
        ),
        body:
            state.loading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      children: [
                        StatTile(
                          label: 'Despesas do mês',
                          value: money(state.expenses, state.currencyCode),
                          icon: Icons.trending_down,
                          color: AppColors.expense,
                        ),
                        const SizedBox(width: 10),
                        StatTile(
                          label: 'Maior categoria',
                          value: maxCategory,
                          icon: Icons.category_outlined,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    const SectionTitle('Despesas por categoria'),
                    AppCard(
                      child:
                          totals.isEmpty
                              ? const Text('Ainda não há despesas neste mês.')
                              : Column(
                                children:
                                    totals.entries
                                        .map(
                                          (entry) => _bar(
                                            entry.key,
                                            entry.value,
                                            state.expenses,
                                            AppColors.primary,
                                            state.currencyCode,
                                          ),
                                        )
                                        .toList(),
                              ),
                    ),
                  ],
                ),
      );
    },
  );

  Widget _bar(
    String label,
    double value,
    double maximum,
    Color color,
    String currency,
  ) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(label)),
            Text(
              money(value, currency),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: maximum <= 0 ? 0 : (value / maximum).clamp(0, 1),
          color: color,
          backgroundColor: AppColors.border,
          minHeight: 7,
          borderRadius: BorderRadius.circular(5),
        ),
      ],
    ),
  );
}
