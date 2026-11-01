import '../../core/config/apex_config.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/finance_category.dart';
import '../../domain/entities/finance_transaction.dart';
import '../../domain/entities/payment_type.dart';
import 'apex_api_client.dart';

class ApexFinanceDataSource {
  ApexFinanceDataSource({ApexApiClient? client})
    : _client =
          client ??
          ApexApiClient(clientId: apexClientId, clientSecret: apexClientSecret);

  static const _base =
      'https://oracleapex.com/ords/projeto_integrador/financeiro';
  static final _itemsUri = Uri.parse('$_base/payment_item');
  static final _categoriesUri = Uri.parse('$_base/category');
  static final _competencesUri = Uri.parse('$_base/period');
  static final _paymentTypesUri = Uri.parse('$_base/payment_type');

  final ApexApiClient _client;
  final Map<String, String> _preferences = {};
  Future<_ApexCatalogs>? _catalogsFuture;

  Future<List<FinanceTransaction>> getTransactions() async {
    final results = await Future.wait([_client.get(_itemsUri), _catalogs()]);
    final catalogs = results[1] as _ApexCatalogs;
    final categories = catalogs.categories;
    final competences = catalogs.competences;
    final paymentTypes = catalogs.paymentTypes;
    String? nameFor(
      List<Map<String, dynamic>> rows,
      Object? id,
      List<String> idKeys,
      List<String> nameKeys,
    ) {
      if (id == null) return null;
      final key = '$id';
      for (final row in rows) {
        if ('${_value(row, idKeys) ?? ''}' == key) {
          final name = _value(row, nameKeys);
          return name?.toString();
        }
      }
      return null;
    }

    return _rows(results[0]).map((row) {
        final id = _value(row, ['payment_item_id', 'id']);
        final categoryId = _integer(_value(row, ['category_id']));
        final competenceId = _integer(_value(row, ['period_id']));
        final paymentTypeId = _integer(_value(row, ['payment_type_id']));
        final period = competences.firstWhere(
          (item) => '${_value(item, ['period_id', 'id'])}' == '$competenceId',
          orElse: () => <String, dynamic>{},
        );
        final competenceDate =
            _date(_value(row, ['period_date'])) ??
            _date(_value(period, ['period_date']));
        return FinanceTransaction(
          id: '$id',
          type: TransactionType.expense,
          description: '${_value(row, ['description']) ?? ''}',
          category:
              _value(row, ['category_name'])?.toString() ??
              nameFor(
                categories,
                categoryId,
                ['category_id', 'id'],
                ['name'],
              ) ??
              'Categoria',
          categoryId: categoryId,
          competenceId: competenceId,
          competenceMonth: competenceDate,
          paymentTypeId: paymentTypeId,
          paymentType:
              nameFor(
                paymentTypes,
                paymentTypeId,
                ['payment_type_id', 'id'],
                ['name'],
              ) ??
              _value(row, ['payment_type_name'])?.toString(),
          date: _date(_value(row, ['due_date'])) ?? DateTime.now(),
          dueDate: _date(_value(row, ['due_date'])),
          paymentDate: _date(_value(row, ['payment_date'])),
          amount: _number(_value(row, ['amount'])),
          paidAmount: _nullableNumber(_value(row, ['payment_amount'])),
        );
      }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<int> saveTransaction(FinanceTransaction transaction) async {
    if (transaction.type != TransactionType.expense) {
      throw const ApexApiException('O MVP conectado ao APEX aceita despesas.');
    }
    final competenceDate = transaction.competenceMonth ?? transaction.date;
    final competenceKey = DateTime(competenceDate.year, competenceDate.month);
    var competences = _rows(await _client.get(_competencesUri));
    var competence = _findByMonth(competences, competenceKey);
    if (competence == null) {
      await _client.post(_competencesUri, {
        'period_date': _datePayload(competenceKey),
        'status': 'A',
        'created_by': apexUsername,
      });
      _catalogsFuture = null;
      competences = _rows(await _client.get(_competencesUri));
      competence = _findByMonth(competences, competenceKey);
    }
    final competenceId = _integer(
      _value(competence ?? {}, ['period_id', 'id']),
    );
    if (competenceId == null) {
      throw const ApexApiException(
        'Não foi possível localizar a competência no APEX.',
      );
    }
    final payload = <String, Object?>{
      'category_id': transaction.categoryId,
      'period_id': competenceId,
      'payment_type_id': transaction.paymentTypeId,
      'description': transaction.description,
      'amount': transaction.amount,
      'due_date': _datePayload(transaction.dueDate ?? transaction.date),
      'payment_date':
          transaction.paymentDate == null
              ? null
              : _datePayload(transaction.paymentDate!),
      'payment_amount': transaction.paidAmount,
      'created_by': apexUsername,
    };
    await _client.post(_itemsUri, payload);
    return -1;
  }

  Future<void> updateTransaction(FinanceTransaction transaction) async {
    if (transaction.id.isEmpty) {
      throw const ApexApiException('A despesa não possui um ID válido.');
    }
    if (transaction.type != TransactionType.expense) {
      throw const ApexApiException('O MVP conectado ao APEX aceita despesas.');
    }

    final competenceDate = transaction.competenceMonth ?? transaction.date;
    final competenceKey = DateTime(competenceDate.year, competenceDate.month);
    var periods = _rows(await _client.get(_competencesUri));
    var period = _findByMonth(periods, competenceKey);
    if (period == null) {
      await _client.post(_competencesUri, {
        'period_date': _datePayload(competenceKey),
        'status': 'A',
        'created_by': apexUsername,
      });
      _catalogsFuture = null;
      periods = _rows(await _client.get(_competencesUri));
      period = _findByMonth(periods, competenceKey);
    }
    final periodId = _integer(_value(period ?? {}, ['period_id', 'id']));
    if (periodId == null || transaction.categoryId == null) {
      throw const ApexApiException(
        'Não foi possível identificar a categoria ou competência da despesa.',
      );
    }

    await _client.put(_resourceUri(_itemsUri, transaction.id), {
      'category_id': transaction.categoryId,
      'period_id': periodId,
      'payment_type_id': transaction.paymentTypeId,
      'description': transaction.description,
      'amount': transaction.amount,
      'due_date': _datePayload(transaction.dueDate ?? transaction.date),
      'payment_date':
          transaction.paymentDate == null
              ? null
              : _datePayload(transaction.paymentDate!),
      'payment_amount': transaction.paidAmount,
      'status': 'A',
    });
  }

  Future<void> deleteTransaction(String id) async {
    await _client.delete(_resourceUri(_itemsUri, id));
  }

  Future<List<FinanceCategory>> getCategories() async =>
      (await _catalogs()).categories
          .where(
            (row) => '${_value(row, ['status']) ?? 'A'}'.toUpperCase() == 'A',
          )
          .map((row) {
            return FinanceCategory(
              id: _integer(_value(row, ['category_id', 'id'])),
              name: '${_value(row, ['name']) ?? ''}',
              type: TransactionType.expense,
              color: AppColors.primary,
              active: true,
            );
          })
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  Future<int> addCategory(FinanceCategory category) async {
    await _client.post(_categoriesUri, {
      'name': category.name,
      'status': 'A',
      'created_by': apexUsername,
    });
    _catalogsFuture = null;
    return -1;
  }

  Future<void> updateCategory(FinanceCategory category) async {
    final id = category.id;
    if (id == null) {
      throw const ApexApiException('A categoria não possui um ID válido.');
    }
    await _client.put(_resourceUri(_categoriesUri, '$id'), {
      'name': category.name,
      'status': 'A',
    });
    _catalogsFuture = null;
  }

  Future<void> deleteCategory(int id) async {
    await _client.delete(_resourceUri(_categoriesUri, '$id'));
    _catalogsFuture = null;
  }

  Future<List<PaymentType>> getPaymentTypes() async =>
      (await _catalogs()).paymentTypes
          .where(
            (row) => '${_value(row, ['status']) ?? 'A'}'.toUpperCase() == 'A',
          )
          .map(
            (row) => PaymentType(
              id: _integer(_value(row, ['payment_type_id', 'id'])) ?? 0,
              name: '${_value(row, ['name']) ?? ''}',
            ),
          )
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  Future<void> addPaymentType(String name) async {
    await _client.post(_paymentTypesUri, {
      'name': name,
      'status': 'A',
      'created_by': apexUsername,
    });
    _catalogsFuture = null;
  }

  Future<Map<String, String>> getPreferences() async => Map.of(_preferences);
  Future<void> savePreference(String key, String value) async {
    _preferences[key] = value;
  }

  Future<void> refreshLookups() async {
    _catalogsFuture = null;
  }

  List<Map<String, dynamic>> _rows(dynamic body) {
    if (body is List)
      return body.whereType<Map>().map(Map<String, dynamic>.from).toList();
    if (body is Map) {
      for (final entry in body.entries) {
        if ([
          'items',
          'data',
          'results',
          'rows',
        ].contains(entry.key.toLowerCase())) {
          return _rows(entry.value);
        }
      }
      return [Map<String, dynamic>.from(body)];
    }
    if (body == null) return [];
    throw const ApexApiException('Formato de resposta inesperado do APEX.');
  }

  Object? _value(Map<String, dynamic> row, List<String> keys) {
    for (final key in keys) {
      for (final entry in row.entries) {
        if (entry.key.toLowerCase() == key.toLowerCase()) return entry.value;
      }
    }
    return null;
  }

  int? _integer(Object? value) {
    if (value is num) return value.toInt();
    return value == null ? null : int.tryParse('$value');
  }

  double _number(Object? value) => double.tryParse('${value ?? 0}') ?? 0;
  double? _nullableNumber(Object? value) =>
      value == null ? null : _number(value);
  DateTime? _date(Object? value) =>
      value == null ? null : DateTime.tryParse('$value');

  Map<String, dynamic>? _findByMonth(
    List<Map<String, dynamic>> rows,
    DateTime month,
  ) {
    for (final row in rows) {
      final date = _date(_value(row, ['period_date']));
      if (date != null && date.year == month.year && date.month == month.month)
        return row;
    }
    return null;
  }

  String _datePayload(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  Uri _resourceUri(Uri collection, String id) =>
      collection.replace(path: '${collection.path}/${Uri.encodeComponent(id)}');

  Future<_ApexCatalogs> _catalogs() async {
    final current = _catalogsFuture;
    if (current != null) return current;
    final request = Future.wait([
      _client.get(_categoriesUri),
      _client.get(_competencesUri),
      _client.get(_paymentTypesUri),
    ]).then(
      (responses) => _ApexCatalogs(
        categories: _rows(responses[0]),
        competences: _rows(responses[1]),
        paymentTypes: _rows(responses[2]),
      ),
    );
    _catalogsFuture = request;
    try {
      return await request;
    } catch (_) {
      _catalogsFuture = null;
      rethrow;
    }
  }
}

class _ApexCatalogs {
  const _ApexCatalogs({
    required this.categories,
    required this.competences,
    required this.paymentTypes,
  });

  final List<Map<String, dynamic>> categories;
  final List<Map<String, dynamic>> competences;
  final List<Map<String, dynamic>> paymentTypes;
}
