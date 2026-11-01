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
      name: findValue(['name']) ?? 'Forma de pagamento sem nome',
      id: findValue(['payment_type_id', 'id']),
      status: findValue(['status']),
    );
  }
}
