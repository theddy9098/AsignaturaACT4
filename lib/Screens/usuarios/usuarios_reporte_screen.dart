import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UsuariosReporteScreen extends StatefulWidget {
  const UsuariosReporteScreen({super.key});

  @override
  State<UsuariosReporteScreen> createState() => _UsuariosReporteScreenState();
}

class _UsuariosReporteScreenState extends State<UsuariosReporteScreen> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController rolController = TextEditingController();

  String nombre = '';
  String rol = '';

  Query<Map<String, dynamic>> getQuery() {
    Query<Map<String, dynamic>> query =
        FirebaseFirestore.instance.collection('usuarios');

    if (nombre.isNotEmpty) {
      query = query.where('nombre', isEqualTo: nombre);
    }

    if (rol.isNotEmpty) {
      query = query.where('rol', isEqualTo: rol);
    }

    return query;
  }

  void aplicarFiltros() {
    setState(() {
      nombre = nombreController.text.trim();
      rol = rolController.text.trim();
    });
  }

  void limpiarFiltros() {
    nombreController.clear();
    rolController.clear();

    setState(() {
      nombre = '';
      rol = '';
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    rolController.dispose();
    super.dispose();
  }

  InputDecoration input(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reporte de usuarios'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: input('Filtrar por nombre'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: rolController,
              decoration: input('Filtrar por rol'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: aplicarFiltros,
                    child: const Text('Aplicar filtros'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: limpiarFiltros,
                    child: const Text('Limpiar'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: getQuery().snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error: ${snapshot.error}'),
                    );
                  }

                  final docs = snapshot.data?.docs ?? [];

                  if (docs.isEmpty) {
                    return const Center(
                      child: Text('No hay resultados para esos filtros'),
                    );
                  }

                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final data = docs[index].data();

                      return Card(
                        child: ListTile(
                          title: Text(data['nombre'] ?? ''),
                          subtitle: Text(
                            'Username: ${data['username'] ?? ''}\n'
                            'Email: ${data['email'] ?? ''}\n'
                            'Rol: ${data['rol'] ?? ''}',
                          ),
                          isThreeLine: true,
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