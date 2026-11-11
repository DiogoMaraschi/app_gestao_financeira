import '../../repositories/finance_repository.dart';

class DeleteCategory {
  const DeleteCategory(this.repository);
  final FinanceRepository repository;

  Future<void> call(int id) => repository.deleteCategory(id);
}
