import 'package:flutter/material.dart';
import '../../domain/entities/finance_category.dart';
import '../../domain/entities/finance_transaction.dart';
import '../../domain/entities/payment_type.dart';
import '../../domain/usecases/categories/add_category.dart';
import '../../domain/usecases/categories/delete_category.dart';
import '../../domain/usecases/categories/get_categories.dart';
import '../../domain/usecases/categories/update_category.dart';
import '../../domain/usecases/preferences/get_preferences.dart';
import '../../domain/usecases/preferences/save_preference.dart';
import '../../domain/usecases/transactions/get_transactions.dart';
import '../../domain/usecases/transactions/delete_transaction.dart';
import '../../domain/usecases/transactions/save_transaction.dart';
import '../../domain/usecases/transactions/update_transaction.dart';

class FinanceController extends ChangeNotifier {
  FinanceController({
    required this.getTransactions,
    required this.saveTransaction,
    required this.updateTransaction,
    required this.deleteTransaction,
    required this.getCategories,
    required this.addCategory,
    required this.updateCategory,
    required this.deleteCategory,
    required this.getPreferences,
    required this.savePreference,
    required this.loadPaymentTypes,
    required this.refreshLookups,
  });

  final GetTransactions getTransactions;
  final SaveTransaction saveTransaction;
  final UpdateTransaction updateTransaction;
  final DeleteTransaction deleteTransaction;
  final GetCategories getCategories;
  final AddCategory addCategory;
  final UpdateCategory updateCategory;
  final DeleteCategory deleteCategory;
  final GetPreferences getPreferences;
  final SavePreference savePreference;
  final Future<List<PaymentType>> Function() loadPaymentTypes;
  final Future<void> Function() refreshLookups;

  DateTime selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);
  List<FinanceCategory> categories = [];
  List<FinanceTransaction> transactions = [];
  List<PaymentType> paymentTypes = [];
  bool notifications = true;
  bool darkMode = false;
  bool budgetAlerts = true;
  String currencyCode = 'BRL';
  bool loading = true;
  String? lastError;

  Future<void> initialize() async {
    loading = true;
    notifyListeners();
    try {
      await refreshLookups();
      final results = await Future.wait([
        getTransactions(),
        getCategories(),
        loadPaymentTypes(),
        getPreferences(),
      ]);
      transactions = results[0] as List<FinanceTransaction>;
      categories = results[1] as List<FinanceCategory>;
      paymentTypes = results[2] as List<PaymentType>;
      final preferences = results[3] as Map<String, String>;
      notifications = preferences['notifications'] != 'false';
      darkMode = preferences['darkMode'] == 'true';
      budgetAlerts = preferences['budgetAlerts'] != 'false';
      currencyCode = preferences['currencyCode'] ?? 'BRL';
      lastError = null;
    } catch (error) {
      lastError = 'Não foi possível carregar os dados do APEX: $error';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  List<FinanceTransaction> get monthTransactions =>
      transactions.where((tx) {
        final month = tx.competenceMonth ?? tx.date;
        return month.year == selectedMonth.year &&
            month.month == selectedMonth.month;
      }).toList();

  double get expenses => monthTransactions
      .where((tx) => tx.type == TransactionType.expense)
      .fold(0, (sum, tx) => sum + tx.effectiveAmount);

  Future<void> save(FinanceTransaction transaction) async {
    await saveTransaction(transaction);
    await initialize();
  }

  Future<void> update(FinanceTransaction transaction) async {
    await updateTransaction(transaction);
    await initialize();
  }

  Future<void> removeTransaction(String id) async {
    await deleteTransaction(id);
    await initialize();
  }

  Future<void> createCategory(FinanceCategory category) async {
    await addCategory(category);
    await initialize();
  }

  Future<void> renameCategory(FinanceCategory category) async {
    await updateCategory(category);
    await initialize();
  }

  Future<void> removeCategory(int id) async {
    await deleteCategory(id);
    await initialize();
  }

  void selectMonth(DateTime value) {
    selectedMonth = DateTime(value.year, value.month);
    notifyListeners();
  }

  void setDarkMode(bool value) =>
      _setPreference('darkMode', value.toString(), () => darkMode = value);
  void setNotifications(bool value) => _setPreference(
    'notifications',
    value.toString(),
    () => notifications = value,
  );
  void setBudgetAlerts(bool value) => _setPreference(
    'budgetAlerts',
    value.toString(),
    () => budgetAlerts = value,
  );
  void setCurrency(String value) =>
      _setPreference('currencyCode', value, () => currencyCode = value);

  void _setPreference(String key, String value, VoidCallback setValue) {
    setValue();
    notifyListeners();
    savePreference(key, value);
  }
}
