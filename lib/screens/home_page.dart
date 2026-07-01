import 'package:flutter/material.dart';

import '../models/proyecto.dart';
import '../services/supabase_service.dart';
import '../widgets/proyecto_card.dart';
import 'agregar_proyecto_page.dart';
import 'detalle_proyecto_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SupabaseService service = SupabaseService();

  late Future<List<Proyecto>> futurosProyectos;

  @override
  void initState() {
    super.initState();
    cargarProyectos();
  }

  void cargarProyectos() {
    futurosProyectos = service.obtenerProyectos();
  }

  Future<void> actualizar() async {
    setState(() {
      cargarProyectos();
    });
  }

  Future<void> eliminar(String id) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Eliminar proyecto"),
        content: const Text("¿Está seguro de eliminar este proyecto?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancelar"),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Eliminar"),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    await service.eliminarProyecto(id);

    actualizar();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.green,
        content: Text("Proyecto eliminado correctamente"),
      ),
    );
  }

  Future<void> nuevoProyecto() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AgregarProyectoPage()),
    );

    actualizar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestión de Proyectos"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: nuevoProyecto,
        icon: const Icon(Icons.add),
        label: const Text("Nuevo"),
      ),

      body: RefreshIndicator(
        onRefresh: actualizar,
        child: FutureBuilder<List<Proyecto>>(
          future: futurosProyectos,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }

            final proyectos = snapshot.data ?? [];

            if (proyectos.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),

                  Icon(Icons.folder_open, size: 90, color: Colors.grey),

                  SizedBox(height: 20),

                  Center(
                    child: Text(
                      "No hay proyectos registrados",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  Center(
                    child: Text("Pulsa el botón Nuevo para crear un proyecto."),
                  ),
                ],
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.only(top: 10, bottom: 90),
              itemCount: proyectos.length,
              itemBuilder: (context, index) {
                final proyecto = proyectos[index];

                return ProyectoCard(
                  proyecto: proyecto,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetalleProyectoPage(proyecto: proyecto),
                      ),
                    );
                  },

                  onEliminar: () {
                    eliminar(proyecto.id!);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
