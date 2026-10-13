import 'package:intl/intl.dart';

String money(num value, [String currencyCode = 'BRL']) {
  final symbol = switch (currencyCode) {
    'USD' => 'US\$',
    'EUR' => '€',
    _ => 'R\$',
  };
  return NumberFormat.currency(
    locale: 'pt_BR',
    name: currencyCode,
    symbol: symbol,
    decimalDigits: 2,
  ).format(value);
}

String dateLabel(DateTime date) =>
    DateFormat('dd/MM/yyyy', 'pt_BR').format(date);
String monthLabel(DateTime date) =>
    DateFormat('MMMM yyyy', 'pt_BR').format(date);
String monthKey(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-01';
