import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'core/dependencies/injection.dart';
import 'core/theme/app_theme.dart';
import 'presentation/controllers/finance_controller.dart';
import 'presentation/screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR');
  runApp(
    ChangeNotifierProvider(
      create: (_) => createFinanceController()..initialize(),
      child: const FinanceApp(),
    ),
  );
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});
  @override
  Widget build(BuildContext context) => Consumer<FinanceController>(
    builder:
        (context, controller, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Meu Financeiro',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: controller.darkMode ? ThemeMode.dark : ThemeMode.light,
          home: const HomeShell(),
        ),
  );
}
