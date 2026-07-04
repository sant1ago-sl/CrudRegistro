import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../models/profesor.dart';

class ProfesorFormPage extends StatefulWidget {
  const ProfesorFormPage({super.key, this.profesor});

  final Profesor? profesor;

  @override
  State<ProfesorFormPage> createState() => _ProfesorFormPageState();
}

class _ProfesorFormPageState extends State<ProfesorFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _apellidoCtrl;
  late final TextEditingController _especialidadCtrl;
  late final TextEditingController _telefonoCtrl;

  bool get _isEditing => widget.profesor != null;

  @override
  void initState() {
    super.initState();
    final p = widget.profesor;
    _nombreCtrl = TextEditingController(text: p?.nombre ?? '');
    _apellidoCtrl = TextEditingController(text: p?.apellido ?? '');
    _especialidadCtrl = TextEditingController(text: p?.especialidad ?? '');
    _telefonoCtrl = TextEditingController(text: p?.telefono ?? '');
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _especialidadCtrl.dispose();
    _telefonoCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final profesor = Profesor(
      id: widget.profesor?.id,
      nombre: _nombreCtrl.text.trim(),
      apellido: _apellidoCtrl.text.trim(),
      especialidad: _especialidadCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
    );

    if (_isEditing) {
      await DatabaseHelper.instance.updateProfesor(profesor);
    } else {
      await DatabaseHelper.instance.insertProfesor(profesor);
    }

    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar profesor' : 'Nuevo profesor'),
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
              controller: _especialidadCtrl,
              decoration: const InputDecoration(
                labelText: 'Especialidad',
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Ingrese la especialidad'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telefonoCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Teléfono',
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Ingrese el teléfono'
                  : null,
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
