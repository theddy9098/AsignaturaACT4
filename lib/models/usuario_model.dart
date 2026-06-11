class UsuarioModel {
  String? uid;
  String username;
  String nombre;
  String email;
  String rol;

  UsuarioModel({
    this.uid,
    required this.username,
    required this.nombre,
    required this.email,
    required this.rol,
  });

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'nombre': nombre,
      'email': email,
      'rol': rol,
    };
  }

  factory UsuarioModel.fromMap(String uid, Map<String, dynamic> map) {
    return UsuarioModel(
      uid: uid,
      username: map['username'] ?? '',
      nombre: map['nombre'] ?? '',
      email: map['email'] ?? '',
      rol: map['rol'] ?? 'usuario',
    );
  }
}