import '../entities/finance_category.dart';
import '../entities/finance_transaction.dart';
import '../entities/payment_type.dart';

abstract interface class FinanceRepository {
  Future<List<FinanceTransaction>> getTransactions();
  Future<int> saveTransaction(FinanceTransaction transaction);
  Future<void> updateTransaction(FinanceTransaction transaction);
  Future<void> deleteTransaction(String id);
  Future<List<FinanceCategory>> getCategories();
  Future<int> addCategory(FinanceCategory category);
  Future<void> updateCategory(FinanceCategory category);
  Future<void> deleteCategory(int id);
  Future<List<PaymentType>> getPaymentTypes();
  Future<Map<String, String>> getPreferences();
  Future<void> savePreference(String key, String value);
  Future<void> refreshLookups();
}
