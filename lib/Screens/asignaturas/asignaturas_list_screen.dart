import 'package:flutter/material.dart';
import '../../models/asignatura_model.dart';
import '../../Services/asignatura_service.dart';
import 'asignatura_form_screen.dart';

class AsignaturasListScreen extends StatelessWidget {
  AsignaturasListScreen({super.key});

  final AsignaturaService _service = AsignaturaService();

  Future<void> eliminar(BuildContext context, String id) async {
    try {
      await _service.eliminarAsignatura(id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Asignatura eliminada')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Asignaturas'),
      ),
      body: StreamBuilder<List<AsignaturaModel>>(
        stream: _service.obtenerAsignaturas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final asignaturas = snapshot.data ?? [];

          if (asignaturas.isEmpty) {
            return const Center(child: Text('No hay asignaturas registradas'));
          }

          return ListView.builder(
            itemCount: asignaturas.length,
            itemBuilder: (context, index) {
              final a = asignaturas[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(a.nombre),
                  subtitle: Text('${a.carrera} - Semestre ${a.semestre}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AsignaturaFormScreen(asignatura: a),
                            ),
                          );

                          if (result == true && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text('Asignatura actualizada correctamente'),
                              ),
                            );
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => eliminar(context, a.id!),
                      ),
                    ],
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(a.nombreCompleto),
                        content: SingleChildScrollView(
                          child: Text(
                            'Descripción: ${a.descripcion}\n\n'
                            'Área: ${a.areaConocimiento}\n'
                            'Carrera: ${a.carrera}\n'
                            'Créditos: ${a.numeroCreditos}\n'
                            'Contenido: ${a.contenidoTematico}\n'
                            'Semestre: ${a.semestre}\n'
                            'Profesor: ${a.profesor}',
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AsignaturaFormScreen(),
            ),
          );

          if (result == true && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Asignatura guardada correctamente'),
              ),
            );
          }
        },
      ),
    );
  }
}