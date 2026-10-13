import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';
import 'categories_screen.dart';
import 'transaction_detail_screen.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});
  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final search = TextEditingController();
  String filter = 'Todos';
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder: (context, state, _) {
      final items =
          state.transactions
              .where(
                (tx) =>
                    (filter == 'Todos' || filter == 'Despesas') &&
                    tx.description.toLowerCase().contains(
                      search.text.toLowerCase(),
                    ),
              )
              .toList()
            ..sort((a, b) => b.date.compareTo(a.date));
      return SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 12, 8),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Movimentações',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Categorias',
                    onPressed:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CategoriesScreen(),
                          ),
                        ),
                    icon: const Icon(Icons.category_outlined),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: search,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Buscar movimentação',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(12),
              child: Row(
                children:
                    ['Todos', 'Despesas']
                        .map(
                          (label) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(label),
                              selected: filter == label,
                              onSelected: (_) => setState(() => filter = label),
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
            Expanded(
              child:
                  state.loading
                      ? const Center(child: CircularProgressIndicator())
                      : items.isEmpty
                      ? const Center(
                        child: Text('Nenhuma movimentação encontrada'),
                      )
                      : ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children:
                            items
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
                                )
                                .toList(),
                      ),
            ),
          ],
        ),
      );
    },
  );
}
