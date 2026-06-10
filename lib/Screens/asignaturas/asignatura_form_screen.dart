import 'package:flutter/material.dart';
import '../../models/asignatura_model.dart';
import '../../Services/asignatura_service.dart';

class AsignaturaFormScreen extends StatefulWidget {
  final AsignaturaModel? asignatura;

  const AsignaturaFormScreen({super.key, this.asignatura});

  @override
  State<AsignaturaFormScreen> createState() => _AsignaturaFormScreenState();
}

class _AsignaturaFormScreenState extends State<AsignaturaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final AsignaturaService _service = AsignaturaService();

  late TextEditingController nombreController;
  late TextEditingController nombreCompletoController;
  late TextEditingController descripcionController;
  late TextEditingController areaController;
  late TextEditingController carreraController;
  late TextEditingController creditosController;
  late TextEditingController contenidoController;
  late TextEditingController semestreController;
  late TextEditingController profesorController;

  bool loading = false;
  bool guardado = false;

  @override
  void initState() {
    super.initState();
    final a = widget.asignatura;

    nombreController = TextEditingController(text: a?.nombre ?? '');
    nombreCompletoController =
        TextEditingController(text: a?.nombreCompleto ?? '');
    descripcionController = TextEditingController(text: a?.descripcion ?? '');
    areaController = TextEditingController(text: a?.areaConocimiento ?? '');
    carreraController = TextEditingController(text: a?.carrera ?? '');
    creditosController =
        TextEditingController(text: a != null ? a.numeroCreditos.toString() : '');
    contenidoController =
        TextEditingController(text: a?.contenidoTematico ?? '');
    semestreController =
        TextEditingController(text: a != null ? a.semestre.toString() : '');
    profesorController = TextEditingController(text: a?.profesor ?? '');
  }

  Future<void> guardar() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() {
        loading = true;
        guardado = false;
      });

      final asignatura = AsignaturaModel(
        id: widget.asignatura?.id,
        nombre: nombreController.text.trim(),
        nombreCompleto: nombreCompletoController.text.trim(),
        descripcion: descripcionController.text.trim(),
        areaConocimiento: areaController.text.trim(),
        carrera: carreraController.text.trim(),
        numeroCreditos: int.parse(creditosController.text.trim()),
        contenidoTematico: contenidoController.text.trim(),
        semestre: int.parse(semestreController.text.trim()),
        profesor: profesorController.text.trim(),
      );

      if (widget.asignatura == null) {
        await _service.crearAsignatura(asignatura);
      } else {
        await _service.actualizarAsignatura(asignatura);
      }

      if (!mounted) return;

      setState(() {
        loading = false;
        guardado = true;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        guardado = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    nombreCompletoController.dispose();
    descripcionController.dispose();
    areaController.dispose();
    carreraController.dispose();
    creditosController.dispose();
    contenidoController.dispose();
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
    String textoBoton = 'Guardar';
    Color? colorBoton;

    if (loading) {
      textoBoton = 'Guardando...';
      colorBoton = Colors.orange;
    } else if (guardado) {
      textoBoton = 'Guardado';
      colorBoton = Colors.green;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.asignatura == null
              ? 'Nueva asignatura'
              : 'Editar asignatura',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombreController,
                decoration: input('Nombre'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nombreCompletoController,
                decoration: input('Nombre completo'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: descripcionController,
                decoration: input('Descripción'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: areaController,
                decoration: input('Área de conocimiento'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: carreraController,
                decoration: input('Carrera'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: creditosController,
                keyboardType: TextInputType.number,
                decoration: input('Número de créditos'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: contenidoController,
                decoration: input('Contenido temático'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: semestreController,
                keyboardType: TextInputType.number,
                decoration: input('Semestre'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: profesorController,
                decoration: input('Profesor'),
                onChanged: (_) {
                  if (guardado) {
                    setState(() => guardado = false);
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : guardar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorBoton,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    textoBoton,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}