import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/bebidas.dart';
import '../services/beverage_service.dart';

class BebidasScreen extends StatefulWidget {
  const BebidasScreen({super.key});

  @override
  State<BebidasScreen> createState() => _BebidasScreenState();
}

class _BebidasScreenState extends State<BebidasScreen> {
  final _service = BeverageService();
  final _nombreCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final _tipoCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _agregar() {
    if (_nombreCtrl.text.trim().isEmpty) {
      _showSnackBar('Ingresa el nombre de la bebida', Colors.orange);
      return;
    }
    if (_precioCtrl.text.trim().isEmpty) {
      _showSnackBar('Ingresa el precio de la bebida', Colors.orange);
      return;
    }
    if (_tipoCtrl.text.trim().isEmpty) {
      _showSnackBar('Ingresa el tipo de bebida', Colors.orange);
      return;
    }

    final precio = double.tryParse(_precioCtrl.text.trim());
    if (precio == null || precio <= 0) {
      _showSnackBar('Ingresa un precio válido mayor a 0', Colors.orange);
      return;
    }

    final bebida = Bebidas(
      id: '',
      nombre: _nombreCtrl.text.trim(),
      precio: precio,
      tipo: _tipoCtrl.text.trim(),
    );

    _service.addBeverage(bebida).then((_) {
      _showSnackBar('Bebida agregada correctamente', Colors.green);
      _nombreCtrl.clear();
      _precioCtrl.clear();
      _tipoCtrl.clear();
    }).catchError((error) {
      _showSnackBar('Error al agregar bebida', Colors.red);
    });
  }

  void _showSnackBar(String msg, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(10),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _confirmarEliminar(String id, String nombre) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('Confirmar eliminación', style: TextStyle(color: Colors.brown)),
        content: Text('¿Estás seguro de eliminar "$nombre"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Colors.red, Colors.redAccent]),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
                _service.deleteBeverage(id).then((_) {
                  _showSnackBar('Bebida eliminada correctamente', Colors.green);
                }).catchError((error) {
                  _showSnackBar('Error al eliminar bebida', Colors.red);
                });
              },
              child: const Text('Eliminar', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _precioCtrl.dispose();
    _tipoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.brown.shade50, Colors.orange.shade50],
          ),
        ),
        child: Column(
          children: [
            Card(
              margin: const EdgeInsets.all(12),
              elevation: 5,
              shadowColor: Colors.brown.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.white, Colors.brown.shade50],
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.brown.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.local_drink, color: Colors.brown, size: 24),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Agregar Nueva Bebida',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _nombreCtrl,
                        decoration: InputDecoration(
                          labelText: 'Nombre de la bebida',
                          hintText: 'Ej: Café Late',
                          prefixIcon: const Icon(Icons.local_drink, color: Colors.brown),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.brown.shade200),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.brown.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.brown, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: TextField(
                              controller: _precioCtrl,
                              decoration: InputDecoration(
                                labelText: 'Precio',
                                hintText: '0.00',
                                prefixIcon: const Icon(Icons.attach_money, color: Colors.brown),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.brown.shade200),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.brown.shade200),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: Colors.brown, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 3,
                            child: TextField(
                              controller: _tipoCtrl,
                              decoration: InputDecoration(
                                labelText: 'Tipo de bebida',
                                hintText: 'Ej: Caliente, Fría, Jugo...',
                                prefixIcon: const Icon(Icons.category, color: Colors.brown),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.brown.shade200),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.brown.shade200),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: Colors.brown, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Colors.brown, Color(0xFF8D6E63)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.brown.withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: IconButton(
                              onPressed: _agregar,
                              icon: const Icon(Icons.add, color: Colors.white, size: 28),
                              tooltip: 'Agregar bebida',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: StreamBuilder<List<Bebidas>>(
                stream: _service.getBeverages(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Colors.brown),
                          SizedBox(height: 16),
                          Text('Cargando bebidas...', style: TextStyle(color: Colors.brown)),
                        ],
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline, size: 60, color: Colors.red.shade300),
                          const SizedBox(height: 16),
                          const Text('Error al cargar bebidas', style: TextStyle(fontSize: 16, color: Colors.red)),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => setState(() {}),
                            icon: const Icon(Icons.refresh),
                            label: const Text('Reintentar'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.brown,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.local_drink, size: 80, color: Colors.brown.shade200),
                          const SizedBox(height: 16),
                          const Text(
                            'No hay bebidas registradas',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.brown),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Agrega una nueva bebida usando el formulario',
                            style: TextStyle(color: Colors.brown.shade400),
                          ),
                        ],
                      ),
                    );
                  }

                  final bebidas = snapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: bebidas.length,
                    itemBuilder: (context, index) {
                      final bebida = bebidas[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        elevation: 3,
                        shadowColor: Colors.brown.withOpacity(0.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.brown.shade300, Colors.orange.shade300],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.local_cafe, color: Colors.white, size: 30),
                          ),
                          title: Text(
                            bebida.nombre,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.brown),
                          ),
                          subtitle: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '\$${bebida.precio.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    color: Colors.green.shade700,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  bebida.tipo,
                                  style: TextStyle(
                                    color: Colors.blue.shade700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          trailing: Container(
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              tooltip: 'Eliminar bebida',
                              onPressed: () => _confirmarEliminar(bebida.id, bebida.nombre),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}