import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/proyecto.dart';
import '../models/tarea.dart';

class SupabaseService {
  final SupabaseClient client = Supabase.instance.client;

  // ==========================
  // PROYECTOS
  // ==========================

  Future<List<Proyecto>> obtenerProyectos() async {
    final response = await client
        .from('proyectos')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((e) => Proyecto.fromMap(e)).toList();
  }

  Future<Proyecto?> obtenerProyecto(String id) async {
    final response = await client
        .from('proyectos')
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;

    return Proyecto.fromMap(response);
  }

  Future<void> insertarProyecto(Proyecto proyecto) async {
    await client.from('proyectos').insert(proyecto.toMap());
  }

  Future<void> actualizarProyecto(Proyecto proyecto) async {
    await client
        .from('proyectos')
        .update(proyecto.toMap())
        .eq('id', proyecto.id!);
  }

  Future<void> eliminarProyecto(String id) async {
    await client.from('proyectos').delete().eq('id', id);
  }

  // ==========================
  // TAREAS
  // ==========================

  Future<List<Tarea>> obtenerTareas(String proyectoId) async {
    final response = await client
        .from('tareas')
        .select()
        .eq('proyecto_id', proyectoId)
        .order('created_at');

    return (response as List).map((e) => Tarea.fromMap(e)).toList();
  }

  Future<void> insertarTarea(Tarea tarea) async {
    await client.from('tareas').insert(tarea.toMap());
  }

  Future<void> actualizarTarea(Tarea tarea) async {
    await client.from('tareas').update(tarea.toMap()).eq('id', tarea.id!);
  }

  Future<void> eliminarTarea(String id) async {
    await client.from('tareas').delete().eq('id', id);
  }
}
