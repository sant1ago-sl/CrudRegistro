class Profesor {
  final int? id;
  final String nombre;
  final String apellido;
  final String especialidad;
  final String telefono;

  Profesor({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.especialidad,
    required this.telefono,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'apellido': apellido,
      'especialidad': especialidad,
      'telefono': telefono,
    };
  }

  factory Profesor.fromMap(Map<String, Object?> map) {
    return Profesor(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      apellido: map['apellido'] as String,
      especialidad: map['especialidad'] as String,
      telefono: map['telefono'] as String,
    );
  }
}
