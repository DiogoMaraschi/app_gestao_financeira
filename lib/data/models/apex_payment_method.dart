class ApexPaymentMethod {
  const ApexPaymentMethod({required this.name, this.id, this.status});

  final String name;
  final String? id;
  final String? status;

  factory ApexPaymentMethod.fromJson(Map<String, dynamic> json) {
    String? findValue(List<String> names) {
      for (final name in names) {
        for (final entry in json.entries) {
          if (entry.key.toLowerCase() == name.toLowerCase() &&
              entry.value != null) {
            return entry.value.toString();
          }
        }
      }
      return null;
    }

    return ApexPaymentMethod(
      name:
          findValue(['nome', 'name', 'descricao', 'description']) ??
          'Forma de pagamento sem nome',
      id: findValue([
        'id',
        'id_tipopag',
        'id_tipo_pagamento',
        'id_tipo_pag',
        'id_tip_pag',
        'id_tipopagamento',
        'codigo',
      ]),
      status: findValue(['status']),
    );
  }
}
