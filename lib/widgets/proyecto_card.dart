import 'package:flutter/material.dart';

import '../models/proyecto.dart';

class ProyectoCard extends StatelessWidget {
  final Proyecto proyecto;
  final VoidCallback onTap;
  final VoidCallback onEliminar;

  const ProyectoCard({
    super.key,
    required this.proyecto,
    required this.onTap,
    required this.onEliminar,
  });

  Color get colorEstado {
    switch (proyecto.estado) {
      case "Pendiente":
        return Colors.orange;

      case "En progreso":
        return Colors.blue;

      case "Finalizado":
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  Color get colorPrioridad {
    switch (proyecto.prioridad) {
      case "Alta":
        return Colors.red;

      case "Media":
        return Colors.orange;

      case "Baja":
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    child: Icon(Icons.folder_copy),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          proyecto.nombre,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          proyecto.responsable,
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Text(
                proyecto.descripcion ?? "",
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Chip(
                    avatar: const Icon(
                      Icons.flag,
                      color: Colors.white,
                      size: 18,
                    ),
                    backgroundColor: colorPrioridad,
                    label: Text(
                      proyecto.prioridad,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Chip(
                    avatar: const Icon(
                      Icons.task_alt,
                      color: Colors.white,
                      size: 18,
                    ),
                    backgroundColor: colorEstado,
                    label: Text(
                      proyecto.estado,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              if (proyecto.fechaInicio != null)
                Text(
                  "Inicio: ${proyecto.fechaInicio!.day}/${proyecto.fechaInicio!.month}/${proyecto.fechaInicio!.year}",
                ),

              if (proyecto.fechaFin != null)
                Text(
                  "Fin: ${proyecto.fechaFin!.day}/${proyecto.fechaFin!.month}/${proyecto.fechaFin!.year}",
                ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FilledButton.icon(
                    onPressed: onTap,
                    icon: const Icon(Icons.visibility),
                    label: const Text("Ver"),
                  ),

                  const SizedBox(width: 10),

                  FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: onEliminar,
                    icon: const Icon(Icons.delete),
                    label: const Text("Eliminar"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
