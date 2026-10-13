import '../../entities/finance_category.dart';
import '../../repositories/finance_repository.dart';

class GetCategories {
  const GetCategories(this.repository);
  final FinanceRepository repository;
  Future<List<FinanceCategory>> call() => repository.getCategories();
}
