import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/asignatura_model.dart';

class AsignaturaService {
  final CollectionReference _asignaturasRef =
      FirebaseFirestore.instance.collection('asignaturas');

  Future<void> crearAsignatura(AsignaturaModel asignatura) async {
    await _asignaturasRef.add(asignatura.toMap());
  }

  Stream<List<AsignaturaModel>> obtenerAsignaturas() {
    return _asignaturasRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return AsignaturaModel.fromMap(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }
  
  Future<void> actualizarAsignatura(AsignaturaModel asignatura) async {
    await _asignaturasRef.doc(asignatura.id).update(asignatura.toMap());
  }

  Future<void> eliminarAsignatura(String id) async {
    await _asignaturasRef.doc(id).delete();
  }
}