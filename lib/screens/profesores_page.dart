import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../models/profesor.dart';
import 'profesor_form_page.dart';

class ProfesoresPage extends StatefulWidget {
  const ProfesoresPage({super.key});

  @override
  State<ProfesoresPage> createState() => _ProfesoresPageState();
}

class _ProfesoresPageState extends State<ProfesoresPage> {
  List<Profesor> _profesores = [];
  bool _cargando = true;
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchTerm = '';

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final data = await DatabaseHelper.instance.getProfesores();
    setState(() {
      _profesores = data;
      _cargando = false;
    });
  }

  Future<void> _abrirFormulario({Profesor? profesor}) async {
    final cambiado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => ProfesorFormPage(profesor: profesor)),
    );
    if (cambiado == true) _cargar();
  }

  Future<void> _eliminar(Profesor profesor) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar profesor'),
        content: Text(
          '¿Seguro que deseas eliminar a ${profesor.nombre} ${profesor.apellido}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmado == true) {
      await DatabaseHelper.instance.deleteProfesor(profesor.id!);
      _cargar();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _profesores.isEmpty
              ? const Center(child: Text('No hay profesores registrados'))
              : RefreshIndicator(
                  onRefresh: _cargar,
                  child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: _profesores.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final profesor = _profesores[index];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(
                              profesor.nombre.isNotEmpty
                                  ? profesor.nombre[0].toUpperCase()
                                  : '?',
                            ),
                          ),
                          title: Text(
                            '${profesor.nombre} ${profesor.apellido}',
                          ),
                          subtitle: Text(
                            '${profesor.especialidad}  •  ${profesor.telefono}',
                          ),
                          onTap: () => _abrirFormulario(profesor: profesor),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _eliminar(profesor),
                          ),
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
