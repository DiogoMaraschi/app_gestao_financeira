import '../../entities/finance_category.dart';
import '../../repositories/finance_repository.dart';

class UpdateCategory {
  const UpdateCategory(this.repository);

  final FinanceRepository repository;

  Future<void> call(FinanceCategory category) =>
      repository.updateCategory(category);
}
