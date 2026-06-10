class AsignaturaModel {
  String? id;
  String nombre;
  String nombreCompleto;
  String descripcion;
  String areaConocimiento;
  String carrera;
  int numeroCreditos;
  String contenidoTematico;
  int semestre;
  String profesor;

  AsignaturaModel({
    this.id,
    required this.nombre,
    required this.nombreCompleto,
    required this.descripcion,
    required this.areaConocimiento,
    required this.carrera,
    required this.numeroCreditos,
    required this.contenidoTematico,
    required this.semestre,
    required this.profesor,
  });

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'nombreCompleto': nombreCompleto,
      'descripcion': descripcion,
      'areaConocimiento': areaConocimiento,
      'carrera': carrera,
      'numeroCreditos': numeroCreditos,
      'contenidoTematico': contenidoTematico,
      'semestre': semestre,
      'profesor': profesor,
    };
  }

  factory AsignaturaModel.fromMap(String id, Map<String, dynamic> map) {
    return AsignaturaModel(
      id: id,
      nombre: map['nombre'] ?? '',
      nombreCompleto: map['nombreCompleto'] ?? '',
      descripcion: map['descripcion'] ?? '',
      areaConocimiento: map['areaConocimiento'] ?? '',
      carrera: map['carrera'] ?? '',
      numeroCreditos: map['numeroCreditos'] ?? 0,
      contenidoTematico: map['contenidoTematico'] ?? '',
      semestre: map['semestre'] ?? 0,
      profesor: map['profesor'] ?? '',
    );
  }
}