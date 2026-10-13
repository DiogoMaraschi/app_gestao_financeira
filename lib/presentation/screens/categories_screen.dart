import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/finance_category.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});
  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder:
        (context, state, _) => Scaffold(
          appBar: AppBar(
            title: const Text('Categorias'),
            actions: [
              IconButton(
                tooltip: 'Adicionar categoria',
                onPressed: () => _addCategory(context),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          body:
              state.loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (state.lastError != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            state.lastError!,
                            style: const TextStyle(color: AppColors.expense),
                          ),
                        ),
                      if (state.categories.isEmpty)
                        const AppCard(
                          child: Text(
                            'Ainda não há categorias. Adicione uma para registrar movimentações.',
                          ),
                        ),
                      ...state.categories.map(
                        (category) => AppCard(
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: category.color.withOpacity(.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Center(
                                  child: Text(
                                    category.emoji,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      category.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      'Despesa',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
        ),
  );

  Future<void> _addCategory(BuildContext context) async {
    final controller = TextEditingController();
    var emoji = '✨';
    const emojis = [
      '✨',
      '🏠',
      '🍽️',
      '🚗',
      '💊',
      '🎮',
      '💼',
      '🏋️',
      '⛽',
      '🔧',
      '✈️',
      '💻',
    ];
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder:
          (sheetContext) => StatefulBuilder(
            builder:
                (sheetContext, setSheetState) => Padding(
                  padding: EdgeInsets.fromLTRB(
                    24,
                    24,
                    24,
                    MediaQuery.viewInsetsOf(sheetContext).bottom + 24,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nova categoria',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: controller,
                        autofocus: true,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: 'Nome da categoria',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children:
                            emojis
                                .map(
                                  (item) => ChoiceChip(
                                    label: Text(item),
                                    selected: emoji == item,
                                    onSelected:
                                        (_) =>
                                            setSheetState(() => emoji = item),
                                  ),
                                )
                                .toList(),
                      ),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        label: 'Adicionar',
                        onPressed: () async {
                          final name = controller.text.trim();
                          if (name.isEmpty) return;
                          final finance = context.read<FinanceController>();
                          final category = FinanceCategory(
                            id: null,
                            name: name,
                            type: TransactionType.expense,
                            emoji: emoji,
                            color: AppColors.primary,
                          );
                          try {
                            await finance.createCategory(category);
                            if (sheetContext.mounted)
                              Navigator.pop(sheetContext);
                          } catch (error) {
                            if (sheetContext.mounted)
                              ScaffoldMessenger.of(sheetContext).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Não foi possível adicionar: $error',
                                  ),
                                ),
                              );
                          }
                        },
                      ),
                    ],
                  ),
                ),
          ),
    );
    controller.dispose();
  }
}
