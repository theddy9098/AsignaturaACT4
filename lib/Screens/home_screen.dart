import 'package:flutter/material.dart';
import '../models/usuario_model.dart';
import '../Services/auth_service.dart';
import '../Services/usuario_service.dart';
import 'login_screen.dart';
import 'asignaturas/asignaturas_list_screen.dart';
import 'asignaturas/asignaturas_reporte_screen.dart';
import 'usuarios/usuarios_list_screen.dart';
import 'usuarios/usuarios_reporte_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    await AuthService().logout();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text('No hay usuario autenticado'),
        ),
      );
    }

    return FutureBuilder<UsuarioModel?>(
      future: UsuarioService().obtenerUsuarioPorUid(user.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Inicio')),
            body: Center(
              child: Text('Error al cargar usuario: ${snapshot.error}'),
            ),
          );
        }

        final usuario = snapshot.data;
        final esAdmin = usuario?.rol == 'admin';

        return Scaffold(
          appBar: AppBar(
            title: const Text('Inicio'),
            actions: [
              IconButton(
                onPressed: () => logout(context),
                icon: const Icon(Icons.logout),
                tooltip: 'Cerrar sesión',
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Bienvenido: ${user.email ?? "Usuario"}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rol: ${usuario?.rol ?? "usuario"}',
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AsignaturasListScreen(),
                          ),
                        );
                      },
                      child: const Text('CRUD de asignaturas'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const AsignaturasReporteScreen(),
                          ),
                        );
                      },
                      child: const Text('Reporte de asignaturas'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (esAdmin)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UsuariosListScreen(),
                            ),
                          );
                        },
                        child: const Text('Listado de usuarios'),
                      ),
                    ),
                  if (esAdmin) const SizedBox(height: 12),
                  if (esAdmin)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const UsuariosReporteScreen(),
                            ),
                          );
                        },
                        child: const Text('Reporte de usuarios'),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}