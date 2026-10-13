import '../../repositories/finance_repository.dart';

class GetPreferences {
  const GetPreferences(this.repository);
  final FinanceRepository repository;
  Future<Map<String, String>> call() => repository.getPreferences();
}
