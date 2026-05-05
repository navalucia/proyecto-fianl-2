class Client {
  final String id;
  final String name;
  final String phone;

  Client({required this.id, required this.name, required this.phone});

  Map<String, dynamic> toMap() => {'name': name, 'phone': phone};

  factory Client.fromMap(String id, Map<String, dynamic> map) {
    return Client(
      id: id,
      name: map['name'] ?? 'Sin nombre',
      phone: map['phone'] ?? 'N/A',
    );
  }
}