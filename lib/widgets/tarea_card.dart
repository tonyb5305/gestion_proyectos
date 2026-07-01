import 'package:flutter/material.dart';

import '../models/tarea.dart';

class TareaCard extends StatelessWidget {
  final Tarea tarea;
  final VoidCallback onEliminar;

  const TareaCard({super.key, required this.tarea, required this.onEliminar});

  Color colorEstado() {
    switch (tarea.estado) {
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

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorEstado(),
          child: const Icon(Icons.task, color: Colors.white),
        ),

        title: Text(
          tarea.titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (tarea.descripcion != null) Text(tarea.descripcion!),

            const SizedBox(height: 5),

            Chip(
              backgroundColor: colorEstado(),
              label: Text(
                tarea.estado,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onEliminar,
        ),
      ),
    );
  }
}
