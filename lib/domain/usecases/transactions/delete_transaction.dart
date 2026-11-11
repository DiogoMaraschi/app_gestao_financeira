import '../../repositories/finance_repository.dart';

class DeleteTransaction {
  const DeleteTransaction(this.repository);
  final FinanceRepository repository;

  Future<void> call(String id) => repository.deleteTransaction(id);
}
