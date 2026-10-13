import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../controllers/finance_controller.dart';
import '../widgets/ui_components.dart';
import 'apex_payment_methods_screen.dart';
import 'categories_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder:
        (context, state, _) => Scaffold(
          appBar: AppBar(title: const Text('Perfil')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppCard(
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        'D',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daniel Pinheiro',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Daniel Pinheiro · Oracle APEX',
                          style: TextStyle(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SectionTitle('Preferências'),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Notificações'),
                      subtitle: const Text('Lembretes e alertas'),
                      value: state.notifications,
                      onChanged: state.setNotifications,
                      activeColor: AppColors.primary,
                    ),
                    SwitchListTile(
                      title: const Text('Modo escuro'),
                      value: state.darkMode,
                      onChanged: state.setDarkMode,
                      activeColor: AppColors.primary,
                    ),
                    SwitchListTile(
                      title: const Text('Alertas de orçamento'),
                      value: state.budgetAlerts,
                      onChanged: state.setBudgetAlerts,
                      activeColor: AppColors.primary,
                    ),
                    ListTile(
                      title: const Text('Moeda'),
                      trailing: DropdownButton<String>(
                        value: state.currencyCode,
                        items: const [
                          DropdownMenuItem(
                            value: 'BRL',
                            child: Text('BRL · R\$'),
                          ),
                          DropdownMenuItem(
                            value: 'USD',
                            child: Text('USD · US\$'),
                          ),
                          DropdownMenuItem(
                            value: 'EUR',
                            child: Text('EUR · €'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) state.setCurrency(value);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SectionTitle('Aplicativo'),
              AppCard(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.category_outlined),
                      title: const Text('Gerenciar categorias'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap:
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CategoriesScreen(),
                            ),
                          ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.credit_card_outlined),
                      title: const Text('Métodos de pagamento · Oracle APEX'),
                      subtitle: const Text('Consultar e cadastrar'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ApexPaymentMethodsScreen(),
                          ),
                        );
                        if (context.mounted) {
                          await context.read<FinanceController>().initialize();
                        }
                      },
                    ),
                    const ListTile(
                      leading: Icon(Icons.storage_outlined),
                      title: Text('Fonte dos dados'),
                      subtitle: Text(
                        'Oracle APEX · requer conexão com a internet',
                      ),
                    ),
                    const ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text('Sobre'),
                      trailing: Text('v1.0.0'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Os dados financeiros são consultados e salvos no Oracle APEX.',
                  style: TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
  );
}
