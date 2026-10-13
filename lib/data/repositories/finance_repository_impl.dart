import '../../domain/entities/finance_category.dart';
import '../../domain/entities/finance_transaction.dart';
import '../../domain/entities/payment_type.dart';
import '../../domain/repositories/finance_repository.dart';
import '../datasources/apex_finance_datasource.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  FinanceRepositoryImpl(this.dataSource);
  final ApexFinanceDataSource dataSource;

  @override
  Future<List<FinanceTransaction>> getTransactions() =>
      dataSource.getTransactions();
  @override
  Future<int> saveTransaction(FinanceTransaction transaction) =>
      dataSource.saveTransaction(transaction);
  @override
  Future<List<FinanceCategory>> getCategories() => dataSource.getCategories();
  @override
  Future<int> addCategory(FinanceCategory category) =>
      dataSource.addCategory(category);
  @override
  Future<List<PaymentType>> getPaymentTypes() => dataSource.getPaymentTypes();
  @override
  Future<Map<String, String>> getPreferences() => dataSource.getPreferences();
  @override
  Future<void> savePreference(String key, String value) =>
      dataSource.savePreference(key, value);
  @override
  Future<void> refreshLookups() => dataSource.refreshLookups();
}
