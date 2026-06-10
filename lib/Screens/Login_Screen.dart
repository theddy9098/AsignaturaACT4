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
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isLogin ? 'Iniciar sesión' : 'Registrarse'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            if (!isLogin) ...[
              TextField(
                controller: usernameController,
                decoration: input('Username'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nombreController,
                decoration: input('Nombre'),
              ),
              const SizedBox(height: 16),
            ],
            TextField(
              controller: emailController,
              decoration: input('Correo'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: input('Contraseña'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : submit,
              child: Text(
                loading
                    ? 'Cargando...'
                    : isLogin
                        ? 'Ingresar'
                        : 'Crear cuenta',
              ),
            ),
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
                child: const Text('Olvidé mi contraseña'),
              ),
          ],
        ),
      ),
    );
  }
}