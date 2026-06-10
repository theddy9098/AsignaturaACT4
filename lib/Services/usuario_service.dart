import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/usuario_model.dart';

class UsuarioService {
  final CollectionReference _usuariosRef =
      FirebaseFirestore.instance.collection('usuarios');

  Future<void> crearUsuario(UsuarioModel usuario) async {
    await _usuariosRef.doc(usuario.uid).set(usuario.toMap());
  }

  Stream<List<UsuarioModel>> obtenerUsuarios() {
    return _usuariosRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return UsuarioModel.fromMap(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  Future<void> actualizarUsuario(UsuarioModel usuario) async {
    await _usuariosRef.doc(usuario.uid).update(usuario.toMap());
  }

  Future<void> eliminarUsuario(String uid) async {
    await _usuariosRef.doc(uid).delete();
  }

  Future<UsuarioModel?> obtenerUsuarioPorUid(String uid) async {
    final doc = await _usuariosRef.doc(uid).get();

    if (!doc.exists) return null;

    return UsuarioModel.fromMap(
      doc.id,
      doc.data() as Map<String, dynamic>,
    );
  }
}