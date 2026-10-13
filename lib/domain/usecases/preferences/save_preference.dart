import '../../repositories/finance_repository.dart';

class SavePreference {
  const SavePreference(this.repository);
  final FinanceRepository repository;
  Future<void> call(String key, String value) =>
      repository.savePreference(key, value);
}
