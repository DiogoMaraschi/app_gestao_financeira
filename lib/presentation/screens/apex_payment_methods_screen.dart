import 'package:flutter/material.dart';

import '../../core/config/apex_config.dart';
import '../../core/theme/app_theme.dart';
import '../../data/datasources/apex_payment_methods_datasource.dart';
import '../../data/models/apex_payment_method.dart';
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
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Novo método de pagamento'),
            content: TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nome',
                hintText: 'Ex.: Cartão de Crédito',
              ),
              onSubmitted:
                  (value) => Navigator.pop(dialogContext, value.trim()),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancelar'),
              ),
              FilledButton(
                onPressed:
                    () => Navigator.pop(dialogContext, controller.text.trim()),
                child: const Text('Salvar'),
              ),
            ],
          ),
    );
    controller.dispose();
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
