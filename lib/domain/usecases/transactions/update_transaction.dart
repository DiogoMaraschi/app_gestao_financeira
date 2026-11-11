import '../../entities/finance_transaction.dart';
import '../../repositories/finance_repository.dart';

class UpdateTransaction {
  const UpdateTransaction(this.repository);

  final FinanceRepository repository;

  Future<void> call(FinanceTransaction transaction) =>
      repository.updateTransaction(transaction);
}
