import 'package:flutter/material.dart';
import '../models/usuario_model.dart';
import '../Services/auth_service.dart';
import '../Services/usuario_service.dart';
import 'forgot_password_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthService authService = AuthService();
  final UsuarioService usuarioService = UsuarioService();

  bool loading = false;
  bool isLogin = true;

  Future<void> submit() async {
    try {
      setState(() => loading = true);

      if (isLogin) {
        await authService.login(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      } else {
        final credential = await authService.register(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        final user = credential.user;

        if (user != null) {
          final usuario = UsuarioModel(
            uid: user.uid,
            username: usernameController.text.trim(),
            nombre: nombreController.text.trim(),
            email: emailController.text.trim(),
            rol: 'usuario',
          );

          await usuarioService.crearUsuario(usuario);
        }
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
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
    passwordController.dispose();
    super.dispose();
  }

  InputDecoration input(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ButtonStyle blueButtonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFEAF3FF),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.lock_outline,
                  size: 55,
                  color: Colors.blue.shade700,
                ),
                const SizedBox(height: 16),
                Text(
                  isLogin ? 'Iniciar sesión' : 'Crear cuenta',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isLogin
                      ? 'Ingresa con tu correo y contraseña'
                      : 'Completa los datos para registrarte',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 28),
                if (!isLogin) ...[
                  TextField(
                    controller: usernameController,
                    decoration: input('Username'),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nombreController,
                    decoration: input('Nombre'),
                  ),
                  const SizedBox(height: 14),
                ],
                TextField(
                  controller: emailController,
                  decoration: input('Correo electrónico'),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: input('Contraseña'),
                ),
                const SizedBox(height: 22),
                ElevatedButton(
                  style: blueButtonStyle,
                  onPressed: loading ? null : submit,
                  child: Text(
                    loading
                        ? 'Cargando...'
                        : isLogin
                            ? 'Ingresar'
                            : 'Crear cuenta',
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    setState(() {
                      isLogin = !isLogin;
                    });
                  },
                  child: Text(
                    isLogin
                        ? '¿No tienes cuenta? Regístrate'
                        : '¿Ya tienes cuenta? Inicia sesión',
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),
                if (isLogin)
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ForgotPasswordScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      '¿Olvidaste tu contraseña?',
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}