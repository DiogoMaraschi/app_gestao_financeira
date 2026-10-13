import '../../data/datasources/apex_finance_datasource.dart';
import '../../data/repositories/finance_repository_impl.dart';
import '../../domain/usecases/categories/add_category.dart';
import '../../domain/usecases/categories/get_categories.dart';
import '../../domain/usecases/preferences/get_preferences.dart';
import '../../domain/usecases/preferences/save_preference.dart';
import '../../domain/usecases/transactions/get_transactions.dart';
import '../../domain/usecases/transactions/save_transaction.dart';
import '../../presentation/controllers/finance_controller.dart';

FinanceController createFinanceController() {
  final dataSource = ApexFinanceDataSource();
  final repository = FinanceRepositoryImpl(dataSource);
  return FinanceController(
    getTransactions: GetTransactions(repository),
    saveTransaction: SaveTransaction(repository),
    getCategories: GetCategories(repository),
    addCategory: AddCategory(repository),
    getPreferences: GetPreferences(repository),
    savePreference: SavePreference(repository),
    loadPaymentTypes: dataSource.getPaymentTypes,
    refreshLookups: dataSource.refreshLookups,
  );
}
