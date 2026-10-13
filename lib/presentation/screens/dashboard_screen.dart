import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';
import 'transaction_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder: (context, state, _) {
      if (state.loading)
        return const Center(child: CircularProgressIndicator());
      return CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.paddingOf(context).top + 12,
                20,
                24,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3D4ED7), Color(0xFF6366F1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Olá, Daniel! 👋',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  DropdownButton<DateTime>(
                    value: DateTime(
                      state.selectedMonth.year,
                      state.selectedMonth.month,
                    ),
                    underline: const SizedBox(),
                    dropdownColor: AppColors.primary,
                    style: const TextStyle(color: Colors.white),
                    iconEnabledColor: Colors.white,
                    items: List.generate(12, (i) {
                      final month = DateTime(DateTime.now().year, i + 1);
                      return DropdownMenuItem(
                        value: month,
                        child: Text(monthLabel(month)),
                      );
                    }),
                    onChanged: (month) {
                      if (month != null) state.selectMonth(month);
                    },
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Despesas do mês',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          money(state.expenses, state.currencyCode),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Total registrado no Oracle APEX',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (state.lastError != null)
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(state.lastError!),
                        TextButton.icon(
                          onPressed: state.initialize,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Tentar novamente'),
                        ),
                      ],
                    ),
                  ),
                Row(
                  children: [
                    StatTile(
                      label: 'Despesas',
                      value: money(state.expenses, state.currencyCode),
                      icon: Icons.trending_down,
                      color: AppColors.expense,
                    ),
                  ],
                ),
                const SectionTitle('Despesas por categoria'),
                AppCard(child: Column(children: _categoryBars(state))),
                SectionTitle(
                  'Últimas movimentações',
                  trailing: TextButton(onPressed: () {}, child: const Text('')),
                ),
                if (state.monthTransactions.isEmpty)
                  const AppCard(
                    child: Text(
                      'Ainda não há movimentações neste mês. Toque em + para adicionar a primeira.',
                    ),
                  ),
                ...state.monthTransactions.reversed
                    .take(5)
                    .map(
                      (tx) => TransactionTile(
                        tx: tx,
                        currencyCode: state.currencyCode,
                        onTap:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) => TransactionDetailScreen(
                                      transactionId: tx.id,
                                    ),
                              ),
                            ),
                      ),
                    ),
              ]),
            ),
          ),
        ],
      );
    },
  );

  List<Widget> _categoryBars(FinanceController state) {
    final totals = <FinanceCategoryKey, double>{};
    for (final tx in state.monthTransactions.where(
      (tx) => tx.type == TransactionType.expense,
    )) {
      totals[FinanceCategoryKey(tx.category, tx.categoryId)] =
          (totals[FinanceCategoryKey(tx.category, tx.categoryId)] ?? 0) +
          tx.effectiveAmount;
    }
    if (totals.isEmpty)
      return [const Text('Suas despesas por categoria aparecerão aqui.')];
    final maximum = totals.values.reduce((a, b) => a > b ? a : b);
    return totals.entries
        .take(5)
        .map(
          (entry) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: Text(entry.key.name)),
                    Text(money(entry.value, state.currencyCode)),
                  ],
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: entry.value / maximum,
                  color: AppColors.primary,
                  backgroundColor: AppColors.border,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ),
        )
        .toList();
  }
}

class FinanceCategoryKey {
  const FinanceCategoryKey(this.name, this.id);
  final String name;
  final int? id;
  @override
  bool operator ==(Object other) =>
      other is FinanceCategoryKey && other.id == id && other.name == name;
  @override
  int get hashCode => Object.hash(name, id);
}
