import 'package:flutter/material.dart';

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
  static final _itemsUri = Uri.parse('$_base/itempagamento');
  static final _categoriesUri = Uri.parse('$_base/categoria');
  static final _competencesUri = Uri.parse('$_base/competencia');
  static final _paymentTypesUri = Uri.parse('$_base/tipopag');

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
        final id = _value(row, ['id_item_pagamento', 'id']);
        final categoryId = _integer(_value(row, ['cod_categoria']));
        final competenceId = _integer(_value(row, ['cod_competencia']));
        final paymentTypeId = _integer(_value(row, ['cod_tipo_pagamento']));
        final competenceDate = _date(
          _value(
            competences.firstWhere(
              (item) =>
                  '${_value(item, ['id_competencia', 'id'])}' ==
                  '$competenceId',
              orElse: () => <String, dynamic>{},
            ),
            ['competencia'],
          ),
        );
        return FinanceTransaction(
          id: '$id',
          type: TransactionType.expense,
          description: '${_value(row, ['descricao']) ?? ''}',
          category:
              nameFor(
                categories,
                categoryId,
                ['id_categoria', 'id'],
                ['nome'],
              ) ??
              'Categoria',
          categoryId: categoryId,
          competenceId: competenceId,
          competenceMonth: competenceDate,
          paymentTypeId: paymentTypeId,
          paymentType: nameFor(
            paymentTypes,
            paymentTypeId,
            ['id_tipo_pagamento', 'id_tipo_pag', 'id_tipopag', 'id'],
            ['nome'],
          ),
          date: _date(_value(row, ['data_vencimento'])) ?? DateTime.now(),
          dueDate: _date(_value(row, ['data_vencimento'])),
          paymentDate: _date(_value(row, ['data_pagamento'])),
          amount: _number(_value(row, ['valor'])),
          paidAmount: _nullableNumber(_value(row, ['valor_pagamento'])),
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
        'competencia': _datePayload(competenceKey),
        'status': 'A',
        'usuario': apexUsername,
      });
      _catalogsFuture = null;
      competences = _rows(await _client.get(_competencesUri));
      competence = _findByMonth(competences, competenceKey);
    }
    final competenceId = _integer(
      _value(competence ?? {}, ['id_competencia', 'id']),
    );
    if (competenceId == null) {
      throw const ApexApiException(
        'Não foi possível localizar a competência no APEX.',
      );
    }
    final payload = <String, Object?>{
      'cod_categoria': transaction.categoryId,
      'cod_competencia': competenceId,
      'cod_tipo_pagamento': transaction.paymentTypeId,
      'descricao': transaction.description,
      'valor': transaction.amount,
      'data_vencimento': _datePayload(transaction.dueDate ?? transaction.date),
      'data_pagamento':
          transaction.paymentDate == null
              ? null
              : _datePayload(transaction.paymentDate!),
      'valor_pagamento': transaction.paidAmount,
      'usuario': apexUsername,
    };
    await _client.post(_itemsUri, payload);
    return -1;
  }

  Future<List<FinanceCategory>> getCategories() async =>
      (await _catalogs()).categories
          .where(
            (row) => '${_value(row, ['status']) ?? 'A'}'.toUpperCase() == 'A',
          )
          .map((row) {
            return FinanceCategory(
              id: _integer(_value(row, ['id_categoria', 'id'])),
              name: '${_value(row, ['nome']) ?? ''}',
              type: TransactionType.expense,
              emoji: '🏷️',
              color: AppColors.primary,
              active: true,
            );
          })
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  Future<int> addCategory(FinanceCategory category) async {
    await _client.post(_categoriesUri, {
      'nome': category.name,
      'status': 'A',
      'usuario': apexUsername,
    });
    _catalogsFuture = null;
    return -1;
  }

  Future<List<PaymentType>> getPaymentTypes() async =>
      (await _catalogs()).paymentTypes
          .where(
            (row) => '${_value(row, ['status']) ?? 'A'}'.toUpperCase() == 'A',
          )
          .map(
            (row) => PaymentType(
              id:
                  _integer(
                    _value(row, [
                      'id_tipo_pagamento',
                      'id_tipo_pag',
                      'id_tipopag',
                      'id',
                    ]),
                  ) ??
                  0,
              name: '${_value(row, ['nome']) ?? ''}',
            ),
          )
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  Future<void> addPaymentType(String name) async {
    await _client.post(_paymentTypesUri, {
      'nome': name,
      'status': 'A',
      'usuario': apexUsername,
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
      final date = _date(_value(row, ['competencia']));
      if (date != null && date.year == month.year && date.month == month.month)
        return row;
    }
    return null;
  }

  String _datePayload(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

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
