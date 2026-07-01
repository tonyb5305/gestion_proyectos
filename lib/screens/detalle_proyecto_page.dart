import 'package:flutter/material.dart';

import '../models/proyecto.dart';

class DetalleProyectoPage extends StatelessWidget {
  final Proyecto proyecto;

  const DetalleProyectoPage({super.key, required this.proyecto});

  Color colorEstado() {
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

  Color colorPrioridad() {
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
    return Scaffold(
      appBar: AppBar(title: const Text("Detalle del Proyecto")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Próximamente: agregar tarea")),
          );
        },
        icon: const Icon(Icons.add_task),
        label: const Text("Nueva tarea"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      proyecto.nombre,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(proyecto.descripcion ?? "Sin descripción"),

                    const SizedBox(height: 20),

                    Wrap(
                      spacing: 10,
                      children: [
                        Chip(
                          backgroundColor: colorPrioridad(),
                          label: Text(
                            proyecto.prioridad,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),

                        Chip(
                          backgroundColor: colorEstado(),
                          label: Text(
                            proyecto.estado,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        const Icon(Icons.person),

                        const SizedBox(width: 10),

                        Expanded(child: Text(proyecto.responsable)),
                      ],
                    ),

                    const SizedBox(height: 15),

                    if (proyecto.fechaInicio != null)
                      Row(
                        children: [
                          const Icon(Icons.calendar_month),

                          const SizedBox(width: 10),

                          Text(
                            "Inicio: ${proyecto.fechaInicio!.day}/${proyecto.fechaInicio!.month}/${proyecto.fechaInicio!.year}",
                          ),
                        ],
                      ),

                    const SizedBox(height: 10),

                    if (proyecto.fechaFin != null)
                      Row(
                        children: [
                          const Icon(Icons.event),

                          const SizedBox(width: 10),

                          Text(
                            "Fin: ${proyecto.fechaFin!.day}/${proyecto.fechaFin!.month}/${proyecto.fechaFin!.year}",
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Tareas",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.assignment_outlined, size: 70, color: Colors.grey),

                  SizedBox(height: 15),

                  Text("Este proyecto aún no tiene tareas."),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
