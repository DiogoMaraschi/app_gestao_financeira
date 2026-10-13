import '../../entities/finance_transaction.dart';
import '../../repositories/finance_repository.dart';

class GetTransactions {
  const GetTransactions(this.repository);
  final FinanceRepository repository;
  Future<List<FinanceTransaction>> call() => repository.getTransactions();
}
