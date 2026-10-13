import '../../entities/finance_transaction.dart';
import '../../repositories/finance_repository.dart';

class SaveTransaction {
  const SaveTransaction(this.repository);
  final FinanceRepository repository;
  Future<int> call(FinanceTransaction transaction) =>
      repository.saveTransaction(transaction);
}
