import '../../entities/finance_category.dart';
import '../../repositories/finance_repository.dart';

class AddCategory {
  const AddCategory(this.repository);
  final FinanceRepository repository;
  Future<int> call(FinanceCategory category) =>
      repository.addCategory(category);
}
