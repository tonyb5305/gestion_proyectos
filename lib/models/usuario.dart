class Usuario {
  final String? id;
  final String nombre;
  final String? correo;
  final String? telefono;

  Usuario({
    this.id,
    required this.nombre,
    this.correo,
    this.telefono,
  });

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'],
      nombre: map['nombre'],
      correo: map['correo'],
      telefono: map['telefono'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'correo': correo,
      'telefono': telefono,
    };
  }
}