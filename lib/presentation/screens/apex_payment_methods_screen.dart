import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/config/apex_config.dart';
import '../../core/theme/app_theme.dart';
import '../../data/datasources/apex_payment_methods_datasource.dart';
import '../../data/models/apex_payment_method.dart';
import '../controllers/finance_controller.dart';
import '../widgets/name_input_dialog.dart';
import '../widgets/ui_components.dart';

class ApexPaymentMethodsScreen extends StatefulWidget {
  const ApexPaymentMethodsScreen({super.key});

  @override
  State<ApexPaymentMethodsScreen> createState() =>
      _ApexPaymentMethodsScreenState();
}

class _ApexPaymentMethodsScreenState extends State<ApexPaymentMethodsScreen> {
  late final ApexPaymentMethodsDataSource _api = ApexPaymentMethodsDataSource(
    clientId: apexClientId,
    clientSecret: apexClientSecret,
    username: apexUsername,
  );
  List<ApexPaymentMethod> _methods = const [];
  bool _loading = true;
  bool _working = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _api.close();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final methods = await _api.getPaymentMethods();
      if (!mounted) return;
      setState(() {
        _methods = methods;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  Future<void> _add() async {
    final name = await showDialog<String>(
      context: context,
      builder:
          (_) => const NameInputDialog(
            title: 'Novo método de pagamento',
            label: 'Nome',
            textCapitalization: TextCapitalization.words,
          ),
    );
    if (name == null || name.isEmpty || !mounted) return;

    setState(() {
      _working = true;
      _error = null;
    });
    try {
      await _api.addPaymentMethod(name);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Método de pagamento cadastrado.')),
      );
      await _load();
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _delete(ApexPaymentMethod method) async {
    final id = method.id;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Excluir tipo de pagamento?'),
            content: Text(
              'Deseja excluir o tipo de pagamento "${method.name}"?',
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
    if (confirmed != true || !mounted) return;

    setState(() {
      _working = true;
      _error = null;
    });
    try {
      await _api.deletePaymentMethod(id);
      if (!mounted) return;
      await context.read<FinanceController>().initialize();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tipo de pagamento excluído.')),
      );
      await _load();
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _edit(ApexPaymentMethod method) async {
    final id = method.id;
    if (id == null) return;
    final name = await showDialog<String>(
      context: context,
      builder:
          (_) => NameInputDialog(
            title: 'Editar tipo de pagamento',
            label: 'Nome',
            initialValue: method.name,
            textCapitalization: TextCapitalization.words,
          ),
    );
    if (name == null || name.isEmpty || name == method.name || !mounted) return;

    setState(() {
      _working = true;
      _error = null;
    });
    try {
      await _api.updatePaymentMethod(id, name);
      if (!mounted) return;
      await context.read<FinanceController>().initialize();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tipo de pagamento atualizado.')),
      );
      await _load();
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Métodos de pagamento · APEX'),
      actions: [
        IconButton(
          tooltip: 'Recarregar lista',
          onPressed: _loading || _working ? null : _load,
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: _loading || _working ? null : _add,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add),
      label: const Text('Adicionar'),
    ),
    body:
        _loading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (_error != null) ...[
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Não foi possível acessar os métodos de pagamento',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(_error!),
                          const SizedBox(height: 8),
                          TextButton.icon(
                            onPressed: _working ? null : _load,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_methods.isEmpty && _error == null)
                    const AppCard(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          'Nenhum método de pagamento encontrado.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  for (final method in _methods)
                    AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.credit_card_outlined),
                        ),
                        title: Text(method.name),
                        subtitle:
                            method.status == null
                                ? null
                                : Text('Status: ${method.status}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Editar tipo de pagamento',
                              onPressed:
                                  _working || method.id == null
                                      ? null
                                      : () => _edit(method),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              tooltip: 'Excluir tipo de pagamento',
                              onPressed:
                                  _working || method.id == null
                                      ? null
                                      : () => _delete(method),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (_working)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
  );
}
