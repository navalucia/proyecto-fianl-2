import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/bebidas.dart';

class BeverageService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Obtener bebidas en tiempo real
  Stream<List<Bebidas>> getBeverages() {
    return _firestore
        .collection('bebidas')
        .orderBy('nombre')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Bebidas.fromMap(doc.id, doc.data()))
            .toList());
  }

  // Agregar bebida
  Future<void> addBeverage(Bebidas bebida) async {
    try {
      await _firestore.collection('bebidas').add(bebida.toMap());
      print('✅ Bebida agregada');
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  // Eliminar bebida
  Future<void> deleteBeverage(String id) async {
    try {
      await _firestore.collection('bebidas').doc(id).delete();
      print('✅ Bebida eliminada');
    } catch (e) {
      print('❌ Error: $e');
    }
  }
}