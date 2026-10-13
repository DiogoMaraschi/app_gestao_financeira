import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../domain/entities/finance_transaction.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});
  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final form = GlobalKey<FormState>();
  final amount = TextEditingController();
  final description = TextEditingController();
  final paidAmount = TextEditingController();
  final type = TransactionType.expense;
  int? categoryId;
  int? paymentTypeId;
  DateTime dueDate = DateTime.now();
  DateTime competenceMonth = DateTime(
    DateTime.now().year,
    DateTime.now().month,
  );
  DateTime? paymentDate;
  bool paid = false;
  bool saving = false;

  @override
  void dispose() {
    amount.dispose();
    description.dispose();
    paidAmount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder: (context, state, _) {
      final categories =
          state.categories.where((item) => item.type == type).toList();
      if (categoryId != null &&
          !categories.any((item) => item.id == categoryId))
        categoryId = null;
      return Scaffold(
        appBar: AppBar(title: const Text('Nova despesa')),
        body: Form(
          key: form,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Nova despesa',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              AppCard(
                child: TextFormField(
                  controller: amount,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: const InputDecoration(
                    prefixText: 'R\$ ',
                    hintText: '0,00',
                    border: InputBorder.none,
                  ),
                  validator:
                      (value) =>
                          _parseMoney(value) == null
                              ? 'Informe um valor maior que zero'
                              : null,
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: description,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(),
                ),
                validator:
                    (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Informe uma descrição'
                            : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int>(
                value: categoryId,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items:
                    categories
                        .map(
                          (item) => DropdownMenuItem(
                            value: item.id,
                            child: Text('${item.emoji} ${item.name}'),
                          ),
                        )
                        .toList(),
                onChanged: (value) => setState(() => categoryId = value),
                validator:
                    (value) => value == null ? 'Selecione uma categoria' : null,
              ),
              if (type == TransactionType.expense) ...[
                const SizedBox(height: 14),
                DropdownButtonFormField<int>(
                  value: paymentTypeId,
                  decoration: const InputDecoration(
                    labelText: 'Forma de pagamento (opcional)',
                    border: OutlineInputBorder(),
                  ),
                  items:
                      state.paymentTypes
                          .map(
                            (item) => DropdownMenuItem(
                              value: item.id,
                              child: Text(item.name),
                            ),
                          )
                          .toList(),
                  onChanged: (value) => setState(() => paymentTypeId = value),
                ),
              ],
              const SizedBox(height: 8),
              _dateField(
                context,
                'Vencimento',
                dueDate,
                (value) => setState(() => dueDate = value),
              ),
              _dateField(
                context,
                'Competência',
                competenceMonth,
                (value) => setState(
                  () => competenceMonth = DateTime(value.year, value.month),
                ),
                monthOnly: true,
              ),
              if (type == TransactionType.expense) ...[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Já foi pago?'),
                  value: paid,
                  onChanged:
                      (value) => setState(() {
                        paid = value;
                        if (value) {
                          paymentDate ??= DateTime.now();
                          if (paidAmount.text.isEmpty) {
                            paidAmount.text = amount.text;
                          }
                        } else {
                          paymentDate = null;
                        }
                      }),
                ),
                if (paid) ...[
                  _dateField(
                    context,
                    'Data do pagamento',
                    paymentDate,
                    (value) => setState(() => paymentDate = value),
                  ),
                  TextFormField(
                    controller: paidAmount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Valor efetivamente pago',
                      prefixText: 'R\$ ',
                      border: OutlineInputBorder(),
                    ),
                    validator:
                        (value) =>
                            paid && _parseMoney(value, allowZero: true) == null
                                ? 'Informe o valor pago'
                                : null,
                  ),
                ],
              ],
              const SizedBox(height: 20),
              PrimaryButton(
                label: saving ? 'Salvando...' : 'Salvar movimentação',
                color: AppColors.expense,
                onPressed: saving ? null : () => _save(state),
              ),
            ],
          ),
        ),
      );
    },
  );

  Widget _dateField(
    BuildContext context,
    String label,
    DateTime? value,
    ValueChanged<DateTime> onChanged, {
    bool monthOnly = false,
  }) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(label),
    subtitle: Text(
      value == null
          ? 'Não informado'
          : monthOnly
          ? monthLabel(value)
          : dateLabel(value),
    ),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [const Icon(Icons.calendar_month)],
    ),
    onTap: () async {
      final selected = await showDatePicker(
        context: context,
        initialDate: value ?? DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2040),
        initialDatePickerMode:
            monthOnly ? DatePickerMode.year : DatePickerMode.day,
      );
      if (selected != null) onChanged(selected);
    },
  );

  Future<void> _save(FinanceController state) async {
    if (!form.currentState!.validate()) return;
    if (categoryId == null) return;
    setState(() => saving = true);
    try {
      final category = state.categories.firstWhere(
        (item) => item.id == categoryId,
      );
      final amountValue = _parseMoney(amount.text)!;
      await state.save(
        FinanceTransaction(
          id: '',
          type: type,
          description: description.text.trim(),
          category: category.name,
          categoryId: category.id,
          date: dueDate,
          amount: amountValue,
          competenceMonth: DateTime(
            competenceMonth.year,
            competenceMonth.month,
          ),
          paymentTypeId: type == TransactionType.expense ? paymentTypeId : null,
          dueDate: dueDate,
          paymentDate:
              type == TransactionType.expense && paid ? paymentDate : null,
          paidAmount:
              type == TransactionType.expense && paid
                  ? (_parseMoney(paidAmount.text, allowZero: true) ??
                      amountValue)
                  : null,
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Não foi possível salvar: $error')),
        );
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  double? _parseMoney(String? input, {bool allowZero = false}) {
    if (input == null) return null;
    var normalized = input.trim().replaceAll('R\$', '').replaceAll(' ', '');
    if (normalized.contains(','))
      normalized = normalized.replaceAll('.', '').replaceAll(',', '.');
    final parsed = double.tryParse(normalized);
    if (parsed == null || parsed < 0 || (!allowZero && parsed == 0))
      return null;
    return parsed;
  }
}
