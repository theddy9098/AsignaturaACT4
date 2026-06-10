import 'package:flutter/material.dart';
import '../../models/usuario_model.dart';
import '../../Services/usuario_service.dart';

class UsuarioFormScreen extends StatefulWidget {
  final UsuarioModel usuario;

  const UsuarioFormScreen({super.key, required this.usuario});

  @override
  State<UsuarioFormScreen> createState() => _UsuarioFormScreenState();
}

class _UsuarioFormScreenState extends State<UsuarioFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final UsuarioService _service = UsuarioService();

  late TextEditingController usernameController;
  late TextEditingController nombreController;
  late TextEditingController emailController;
  late TextEditingController rolController;

  bool loading = false;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController(text: widget.usuario.username);
    nombreController = TextEditingController(text: widget.usuario.nombre);
    emailController = TextEditingController(text: widget.usuario.email);
    rolController = TextEditingController(text: widget.usuario.rol);
  }

  Future<void> guardar() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() => loading = true);

      final usuarioActualizado = UsuarioModel(
        uid: widget.usuario.uid,
        username: usernameController.text.trim(),
        nombre: nombreController.text.trim(),
        email: emailController.text.trim(),
        rol: rolController.text.trim(),
      );

      await _service.actualizarUsuario(usuarioActualizado);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario actualizado')),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    nombreController.dispose();
    emailController.dispose();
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
        title: const Text('Editar usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: usernameController,
                decoration: input('Username'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nombreController,
                decoration: input('Nombre'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: emailController,
                decoration: input('Email'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: rolController,
                decoration: input('Rol'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : guardar,
                  child: Text(loading ? 'Guardando...' : 'Guardar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}