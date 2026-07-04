class Alumno {
  final int? id;
  final String nombre;
  final String apellido;
  final int edad;
  final String grado;

  Alumno({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.grado,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'apellido': apellido,
      'edad': edad,
      'grado': grado,
    };
  }

  factory Alumno.fromMap(Map<String, Object?> map) {
    return Alumno(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      apellido: map['apellido'] as String,
      edad: map['edad'] as int,
      grado: map['grado'] as String,
    );
  }

  Alumno copyWith({int? id}) {
    return Alumno(
      id: id ?? this.id,
      nombre: nombre,
      apellido: apellido,
      edad: edad,
      grado: grado,
    );
  }
}
