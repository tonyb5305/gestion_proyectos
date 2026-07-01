class Proyecto {
  final String? id;
  final String nombre;
  final String? descripcion;
  final String responsable;
  final String prioridad;
  final String estado;
  final DateTime? fechaInicio;
  final DateTime? fechaFin;

  Proyecto({
    this.id,
    required this.nombre,
    this.descripcion,
    required this.responsable,
    required this.prioridad,
    required this.estado,
    this.fechaInicio,
    this.fechaFin,
  });

  factory Proyecto.fromMap(Map<String, dynamic> map) {
    return Proyecto(
      id: map['id'],
      nombre: map['nombre'],
      descripcion: map['descripcion'],
      responsable: map['responsable'],
      prioridad: map['prioridad'],
      estado: map['estado'],
      fechaInicio: map['fecha_inicio'] != null
          ? DateTime.parse(map['fecha_inicio'])
          : null,
      fechaFin: map['fecha_fin'] != null
          ? DateTime.parse(map['fecha_fin'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'responsable': responsable,
      'prioridad': prioridad,
      'estado': estado,
      'fecha_inicio': fechaInicio?.toIso8601String(),
      'fecha_fin': fechaFin?.toIso8601String(),
    };
  }
}
