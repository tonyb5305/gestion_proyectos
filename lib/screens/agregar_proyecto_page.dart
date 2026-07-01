import 'package:flutter/material.dart';

import '../models/proyecto.dart';
import '../services/supabase_service.dart';

class AgregarProyectoPage extends StatefulWidget {
  const AgregarProyectoPage({super.key});

  @override
  State<AgregarProyectoPage> createState() => _AgregarProyectoPageState();
}

class _AgregarProyectoPageState extends State<AgregarProyectoPage> {
  final _formKey = GlobalKey<FormState>();
  final SupabaseService service = SupabaseService();

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController responsableController = TextEditingController();

  DateTime? fechaInicio;
  DateTime? fechaFin;

  String prioridad = "Media";
  String estado = "Pendiente";

  @override
  void dispose() {
    nombreController.dispose();
    descripcionController.dispose();
    responsableController.dispose();
    super.dispose();
  }

  Future<void> seleccionarFechaInicio() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2035),
    );

    if (fecha != null) {
      setState(() {
        fechaInicio = fecha;
      });
    }
  }

  Future<void> seleccionarFechaFin() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaInicio ?? DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2035),
    );

    if (fecha != null) {
      setState(() {
        fechaFin = fecha;
      });
    }
  }

  Future<void> guardarProyecto() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final proyecto = Proyecto(
        nombre: nombreController.text.trim(),
        descripcion: descripcionController.text.trim(),
        responsable: responsableController.text.trim(),
        prioridad: prioridad,
        estado: estado,
        fechaInicio: fechaInicio,
        fechaFin: fechaFin,
      );

      await service.insertarProyecto(proyecto);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Proyecto creado correctamente"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  InputDecoration campo(String texto, IconData icono) {
    return InputDecoration(labelText: texto, prefixIcon: Icon(icono));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nuevo Proyecto")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombreController,
                decoration: campo("Nombre del proyecto", Icons.folder),
                validator: (v) =>
                    v == null || v.isEmpty ? "Ingrese el nombre" : null,
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: descripcionController,
                maxLines: 3,
                decoration: campo("Descripción", Icons.description),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: responsableController,
                decoration: campo("Responsable", Icons.person),
                validator: (v) =>
                    v == null || v.isEmpty ? "Ingrese el responsable" : null,
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                initialValue: prioridad,
                decoration: campo("Prioridad", Icons.flag),
                items: const [
                  DropdownMenuItem(value: "Alta", child: Text("Alta")),
                  DropdownMenuItem(value: "Media", child: Text("Media")),
                  DropdownMenuItem(value: "Baja", child: Text("Baja")),
                ],
                onChanged: (v) {
                  setState(() {
                    prioridad = v!;
                  });
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                initialValue: estado,
                decoration: campo("Estado", Icons.task_alt),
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
                  setState(() {
                    estado = v!;
                  });
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.date_range),
                title: Text(
                  fechaInicio == null
                      ? "Seleccionar fecha inicio"
                      : "Inicio: ${fechaInicio!.day}/${fechaInicio!.month}/${fechaInicio!.year}",
                ),
                onTap: seleccionarFechaInicio,
              ),

              ListTile(
                leading: const Icon(Icons.event),
                title: Text(
                  fechaFin == null
                      ? "Seleccionar fecha fin"
                      : "Fin: ${fechaFin!.day}/${fechaFin!.month}/${fechaFin!.year}",
                ),
                onTap: seleccionarFechaFin,
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: guardarProyecto,
                icon: const Icon(Icons.save),
                label: const Text("Guardar Proyecto"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
