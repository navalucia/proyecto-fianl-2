// Este archivo SOLO debe contener la clase Bebidas (modelo)
class Bebidas {
  final String id;
  final String nombre;
  final double precio;
  final String tipo;

  Bebidas({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.tipo,
  });

  // Convertir de Firestore a Bebidas
  factory Bebidas.fromMap(String id, Map<String, dynamic> map) {
    return Bebidas(
      id: id,
      nombre: map['nombre'] ?? 'Sin nombre',
      precio: (map['precio'] ?? 0.0).toDouble(),
      tipo: map['tipo'] ?? 'Sin tipo',
    );
  }

  // Convertir de Bebidas a Map
  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'precio': precio,
      'tipo': tipo,
    };
  }
}