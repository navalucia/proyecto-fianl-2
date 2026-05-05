import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cafeteria_app/models/client.dart';

class ClientService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Client>> getClients() {
    return _firestore
        .collection('clientes')
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Client.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<void> addClient(Client client) async {
    try {
      await _firestore.collection('clientes').add(client.toMap());
      print('✅ Cliente agregado correctamente');
    } catch (e) {
      print('❌ Error al agregar cliente: $e');
      throw Exception('Error al agregar cliente');
    }
  }

  Future<void> deleteClient(String id) async {
    try {
      await _firestore.collection('clientes').doc(id).delete();
      print('✅ Cliente eliminado correctamente');
    } catch (e) {
      print('❌ Error al eliminar cliente: $e');
      throw Exception('Error al eliminar cliente');
    }
  }
}