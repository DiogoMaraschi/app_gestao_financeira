import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/finance_category.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/name_input_dialog.dart';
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
                                child: Icon(
                                  Icons.category_outlined,
                                  color: category.color,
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
                              IconButton(
                                tooltip: 'Editar categoria',
                                onPressed:
                                    category.id == null
                                        ? null
                                        : () =>
                                            _editCategory(context, category),
                                icon: const Icon(Icons.edit_outlined),
                              ),
                              IconButton(
                                tooltip: 'Excluir categoria',
                                onPressed:
                                    category.id == null
                                        ? null
                                        : () =>
                                            _deleteCategory(context, category),
                                icon: const Icon(Icons.delete_outline),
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
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => const _AddCategorySheet(),
    );
  }

  Future<void> _editCategory(
    BuildContext context,
    FinanceCategory category,
  ) async {
    final name = await showDialog<String>(
      context: context,
      builder:
          (_) => NameInputDialog(
            title: 'Editar categoria',
            label: 'Nome da categoria',
            initialValue: category.name,
          ),
    );
    if (name == null || name.isEmpty || name == category.name || !context.mounted)
      return;

    try {
      await context.read<FinanceController>().renameCategory(
        FinanceCategory(
          id: category.id,
          name: name,
          type: category.type,
          color: category.color,
          active: category.active,
        ),
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Categoria atualizada.')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível atualizar: $error')),
      );
    }
  }

  Future<void> _deleteCategory(
    BuildContext context,
    FinanceCategory category,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Excluir categoria?'),
            content: Text(
              'Deseja excluir a categoria "${category.name}"?',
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
      await context.read<FinanceController>().removeCategory(category.id!);
      if (!context.mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Categoria excluída.')),
      );
    } catch (error, stackTrace) {
      debugPrint('Falha ao excluir categoria ${category.id}: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!context.mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('Não foi possível excluir: $error')),
      );
    }
  }
}

class _AddCategorySheet extends StatefulWidget {
  const _AddCategorySheet();

  @override
  State<_AddCategorySheet> createState() => _AddCategorySheetState();
}

class _AddCategorySheetState extends State<_AddCategorySheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      24,
      24,
      24,
      MediaQuery.viewInsetsOf(context).bottom + 24,
    ),
    child: Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nova categoria',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Nome da categoria',
              border: OutlineInputBorder(),
            ),
            validator:
                (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Informe o nome da categoria'
                        : null,
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            label: _saving ? 'Salvando...' : 'Adicionar',
            onPressed: _saving ? null : _save,
          ),
        ],
      ),
    ),
  );

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);
    final category = FinanceCategory(
      id: null,
      name: _nameController.text.trim(),
      type: TransactionType.expense,
      color: AppColors.primary,
    );

    try {
      await context.read<FinanceController>().createCategory(category);
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Não foi possível adicionar: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
