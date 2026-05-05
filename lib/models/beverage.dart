class Beverage {
  final String? id;
  final String name;
  final String description;
  final double price;
  final String category;

  Beverage({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'category': category,
    };
  }

  factory Beverage.fromMap(Map<String, dynamic> map, String id) {
    return Beverage(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      category: map['category'] ?? '',
    );
  }
}