import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../models/alumno.dart';
import 'alumno_form_page.dart';

class AlumnosPage extends StatefulWidget {
  const AlumnosPage({super.key});

  @override
  State<AlumnosPage> createState() => _AlumnosPageState();
}

class _AlumnosPageState extends State<AlumnosPage> {
  List<Alumno> _alumnos = [];
  bool _cargando = true;
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchTerm = '';

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() {
      setState(() {
        _searchTerm = _searchCtrl.text.trim().toLowerCase();
      });
    });
    _cargar();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _cargar() async {
    final data = await DatabaseHelper.instance.getAlumnos();
    setState(() {
      _alumnos = data;
      _cargando = false;
    });
  }

  Future<void> _abrirFormulario({Alumno? alumno}) async {
    final cambiado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => AlumnoFormPage(alumno: alumno)),
    );
    if (cambiado == true) _cargar();
  }

  Future<void> _eliminar(Alumno alumno) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar alumno'),
        content: Text('¿Seguro que deseas eliminar a ${alumno.nombre} ${alumno.apellido}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmado == true) {
      await DatabaseHelper.instance.deleteAlumno(alumno.id!);
      _cargar();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alumnos')),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _alumnos.isEmpty
              ? const Center(child: Text('No hay alumnos registrados'))
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: TextField(
                        controller: _searchCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Buscar',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: _cargar,
                        child: ListView.separated(
                          padding: const EdgeInsets.all(12),
                          itemCount: _alumnos.where((a) => a.nombre.toLowerCase().contains(_searchTerm) || a.apellido.toLowerCase().contains(_searchTerm) || a.grado.toLowerCase().contains(_searchTerm)).length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final filtered = _alumnos.where((a) => a.nombre.toLowerCase().contains(_searchTerm) || a.apellido.toLowerCase().contains(_searchTerm) || a.grado.toLowerCase().contains(_searchTerm)).toList();
                            final alumno = filtered[index];
                            return Card(
                              child: ListTile(
                                leading: CircleAvatar(
                                  child: Text(alumno.nombre.isNotEmpty ? alumno.nombre[0].toUpperCase() : '?'),
                                ),
                                title: Text('\${alumno.nombre} \${alumno.apellido}'),
                                subtitle: Text('Edad: \${alumno.edad}  •  Grado: \${alumno.grado}'),
                                onTap: () => _abrirFormulario(alumno: alumno),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => _eliminar(alumno),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
