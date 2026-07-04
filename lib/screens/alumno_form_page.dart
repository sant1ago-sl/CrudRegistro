import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../models/alumno.dart';

class AlumnoFormPage extends StatefulWidget {
  const AlumnoFormPage({super.key, this.alumno});

  final Alumno? alumno;

  @override
  State<AlumnoFormPage> createState() => _AlumnoFormPageState();
}

class _AlumnoFormPageState extends State<AlumnoFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _apellidoCtrl;
  late final TextEditingController _edadCtrl;
  late final TextEditingController _gradoCtrl;

  bool get _isEditing => widget.alumno != null;

  @override
  void initState() {
    super.initState();
    final a = widget.alumno;
    _nombreCtrl = TextEditingController(text: a?.nombre ?? '');
    _apellidoCtrl = TextEditingController(text: a?.apellido ?? '');
    _edadCtrl = TextEditingController(text: a?.edad.toString() ?? '');
    _gradoCtrl = TextEditingController(text: a?.grado ?? '');
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _edadCtrl.dispose();
    _gradoCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final alumno = Alumno(
      id: widget.alumno?.id,
      nombre: _nombreCtrl.text.trim(),
      apellido: _apellidoCtrl.text.trim(),
      edad: int.parse(_edadCtrl.text.trim()),
      grado: _gradoCtrl.text.trim(),
    );

    if (_isEditing) {
      await DatabaseHelper.instance.updateAlumno(alumno);
    } else {
      await DatabaseHelper.instance.insertAlumno(alumno);
    }

    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar alumno' : 'Nuevo alumno'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Ingrese el nombre' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _apellidoCtrl,
              decoration: const InputDecoration(
                labelText: 'Apellido',
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Ingrese el apellido'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _edadCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Ingrese la edad';
                if (int.tryParse(v.trim()) == null) return 'Edad inválida';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _gradoCtrl,
              decoration: const InputDecoration(
                labelText: 'Grado / Sección',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Ingrese el grado' : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _guardar,
              icon: const Icon(Icons.save),
              label: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
