import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../api/ingreso_api.dart';
import '../../models/ingreso.dart';
import '../../models/categoria.dart';
import '../../widgets/categoria_dropdown.dart';

class NewIngresoDialog extends StatefulWidget {
  const NewIngresoDialog({super.key});

  @override
  State<NewIngresoDialog> createState() => _NewIngresoDialogState();
}

class _NewIngresoDialogState extends State<NewIngresoDialog> {
  final _formKey = GlobalKey<FormState>();
  final _desc = TextEditingController();
  final _monto = TextEditingController();
  DateTime _fecha = DateTime.now();
  Categoria? _categoria;
  final _api = IngresoApi();
  final _fmt = DateFormat('yyyy-MM-dd');

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
      initialDate: _fecha,
    );
    if (picked != null) setState(() => _fecha = picked);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo ingreso'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _desc,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                prefixIcon: Icon(Icons.edit_note_outlined),
              ),
              validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _monto,
              decoration: const InputDecoration(
                labelText: 'Monto',
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
              validator: (v) => (double.tryParse((v ?? '').replaceAll(',', '.')) == null)
                  ? 'Número inválido'
                  : null,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Text('Fecha: ${_fmt.format(_fecha)}')),
                TextButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.date_range),
                  label: const Text('Cambiar'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            CategoriaDropdown(
              initial: _categoria,
              onChanged: (c) => _categoria = c,
            ),
          ],
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
          label: const Text('Cancelar'),
        ),
        FilledButton.icon(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            final ingreso = Ingreso(
              descripcion: _desc.text,
              monto: double.parse(_monto.text.replaceAll(',', '.')),
              fecha: _fecha,
              categoria: _categoria,
            );
            final created = await _api.create(ingreso);
            if (context.mounted) Navigator.pop(context, created);
          },
          icon: const Icon(Icons.check),
          label: const Text('Guardar'),
        ),
      ],
    );
  }
}
