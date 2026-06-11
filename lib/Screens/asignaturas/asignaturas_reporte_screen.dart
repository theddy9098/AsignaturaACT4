import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AsignaturasReporteScreen extends StatefulWidget {
  const AsignaturasReporteScreen({super.key});

  @override
  State<AsignaturasReporteScreen> createState() =>
      _AsignaturasReporteScreenState();
}

class _AsignaturasReporteScreenState extends State<AsignaturasReporteScreen> {
  final TextEditingController carreraController = TextEditingController();
  final TextEditingController semestreController = TextEditingController();
  final TextEditingController profesorController = TextEditingController();

  String carrera = '';
  String semestre = '';
  String profesor = '';

  Query<Map<String, dynamic>> getQuery() {
    Query<Map<String, dynamic>> query =
        FirebaseFirestore.instance.collection('asignaturas');

    if (carrera.isNotEmpty) {
      query = query.where('carrera', isEqualTo: carrera);
    }

    if (semestre.isNotEmpty) {
      query = query.where('semestre', isEqualTo: int.tryParse(semestre) ?? -1);
    }

    if (profesor.isNotEmpty) {
      query = query.where('profesor', isEqualTo: profesor);
    }

    return query;
  }

  void aplicarFiltros() {
    setState(() {
      carrera = carreraController.text.trim();
      semestre = semestreController.text.trim();
      profesor = profesorController.text.trim();
    });
  }

  void limpiarFiltros() {
    carreraController.clear();
    semestreController.clear();
    profesorController.clear();

    setState(() {
      carrera = '';
      semestre = '';
      profesor = '';
    });
  }

  @override
  void dispose() {
    carreraController.dispose();
    semestreController.dispose();
    profesorController.dispose();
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
        title: const Text('Reporte de asignaturas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: carreraController,
              decoration: input('Filtrar por carrera'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: semestreController,
              keyboardType: TextInputType.number,
              decoration: input('Filtrar por semestre'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: profesorController,
              decoration: input('Filtrar por profesor'),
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
                            'Carrera: ${data['carrera'] ?? ''}\n'
                            'Semestre: ${data['semestre'] ?? ''}\n'
                            'Profesor: ${data['profesor'] ?? ''}',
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