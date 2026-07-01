class Tarea {
  final String? id;
  final String proyectoId;
  final String titulo;
  final String? descripcion;
  final String estado;
  final DateTime? fechaLimite;

  Tarea({
    this.id,
    required this.proyectoId,
    required this.titulo,
    this.descripcion,
    required this.estado,
    this.fechaLimite,
  });

  factory Tarea.fromMap(Map<String, dynamic> map) {
    return Tarea(
      id: map['id'],
      proyectoId: map['proyecto_id'],
      titulo: map['titulo'],
      descripcion: map['descripcion'],
      estado: map['estado'],
      fechaLimite: map['fecha_limite'] != null
          ? DateTime.parse(map['fecha_limite'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'proyecto_id': proyectoId,
      'titulo': titulo,
      'descripcion': descripcion,
      'estado': estado,
      'fecha_limite': fechaLimite?.toIso8601String(),
    };
  }
}