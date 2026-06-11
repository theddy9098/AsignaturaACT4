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

        final ButtonStyle blueButtonStyle = ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        );

        return Scaffold(
          backgroundColor: const Color(0xFFEAF3FF),
          appBar: AppBar(
            title: const Text('Inicio'),
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.black87,
            actions: [
              IconButton(
                onPressed: () => logout(context),
                icon: const Icon(Icons.logout),
                tooltip: 'Cerrar sesión',
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade700,
                        Colors.blue.shade500,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.18),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bienvenido',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        user.email ?? 'Usuario',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Rol: ${usuario?.rol ?? "usuario"}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Opciones',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: blueButtonStyle,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AsignaturasListScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.menu_book_outlined),
                    label: const Text('CRUD de asignaturas'),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: blueButtonStyle,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AsignaturasReporteScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.bar_chart_outlined),
                    label: const Text('Reporte de asignaturas'),
                  ),
                ),
                if (esAdmin) const SizedBox(height: 14),
                if (esAdmin)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: blueButtonStyle,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => UsuariosListScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.people_outline),
                      label: const Text('Listado de usuarios'),
                    ),
                  ),
                if (esAdmin) const SizedBox(height: 14),
                if (esAdmin)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: blueButtonStyle,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const UsuariosReporteScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.analytics_outlined),
                      label: const Text('Reporte de usuarios'),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}