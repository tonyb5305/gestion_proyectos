import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../services/supabase_service.dart';

class AgregarTareaPage extends StatefulWidget {
  final String proyectoId;

  const AgregarTareaPage({super.key, required this.proyectoId});

  @override
  State<AgregarTareaPage> createState() => _AgregarTareaPageState();
}

class _AgregarTareaPageState extends State<AgregarTareaPage> {
  final _formKey = GlobalKey<FormState>();

  final servicio = SupabaseService();

  final tituloController = TextEditingController();

  final descripcionController = TextEditingController();

  DateTime? fechaLimite;

  String estado = "Pendiente";

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  Future<void> seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2035),
    );

    if (fecha != null) {
      setState(() {
        fechaLimite = fecha;
      });
    }
  }

  Future<void> guardar() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      final tarea = Tarea(
        proyectoId: widget.proyectoId,
        titulo: tituloController.text.trim(),
        descripcion: descripcionController.text.trim(),
        estado: estado,
        fechaLimite: fechaLimite,
      );

      await servicio.insertarTarea(tarea);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text("Tarea creada correctamente"),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(e.toString())),
      );
    }
  }

  InputDecoration campo(String texto, IconData icono) {
    return InputDecoration(labelText: texto, prefixIcon: Icon(icono));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nueva Tarea")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: tituloController,
                decoration: campo("Título", Icons.task),
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return "Ingrese un título";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: descripcionController,
                maxLines: 3,
                decoration: campo("Descripción", Icons.description),
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                initialValue: estado,
                decoration: campo("Estado", Icons.flag),
                items: const [
                  DropdownMenuItem(
                    value: "Pendiente",
                    child: Text("Pendiente"),
                  ),

                  DropdownMenuItem(
                    value: "En progreso",
                    child: Text("En progreso"),
                  ),

                  DropdownMenuItem(
                    value: "Finalizado",
                    child: Text("Finalizado"),
                  ),
                ],
                onChanged: (v) {
                  estado = v!;
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(
                  fechaLimite == null
                      ? "Seleccionar fecha límite"
                      : "${fechaLimite!.day}/${fechaLimite!.month}/${fechaLimite!.year}",
                ),
                onTap: seleccionarFecha,
              ),

              const SizedBox(height: 25),

              ElevatedButton.icon(
                onPressed: guardar,
                icon: const Icon(Icons.save),
                label: const Text("Guardar Tarea"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
