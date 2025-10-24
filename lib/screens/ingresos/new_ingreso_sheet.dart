import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../api/ingreso_api.dart';
import '../../models/ingreso.dart';
import '../../models/categoria.dart';
import '../../widgets/categoria_dropdown.dart';

class NewIngresoSheet extends StatefulWidget {
  const NewIngresoSheet({super.key});

  @override
  State<NewIngresoSheet> createState() => _NewIngresoSheetState();
}

class _NewIngresoSheetState extends State<NewIngresoSheet> {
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
      context: context, firstDate: DateTime(now.year - 5), lastDate: DateTime(now.year + 5), initialDate: _fecha,
    );
    if (picked != null) setState(() => _fecha = picked);
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (context, controller) => SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Container(width: 32, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(4)))),
                const SizedBox(height: 12),
                Text('Añadir ingreso', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _desc,
                  decoration: const InputDecoration(labelText: 'Descripción', prefixIcon: Icon(Icons.edit_note_outlined)),
                  validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _monto,
                  decoration: const InputDecoration(labelText: 'Monto', prefixIcon: Icon(Icons.attach_money)),
                  keyboardType: TextInputType.number,
                  validator: (v) => (double.tryParse((v ?? '').replaceAll(',', '.')) == null) ? 'Número inválido' : null,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: Text('Fecha: ${_fmt.format(_fecha)}')),
                    TextButton.icon(onPressed: _pickDate, icon: const Icon(Icons.date_range), label: const Text('Cambiar')),
                  ],
                ),
                const SizedBox(height: 12),
                CategoriaDropdown(initial: _categoria, onChanged: (c) => _categoria = c),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar'))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        icon: const Icon(Icons.check),
                        label: const Text('Guardar'),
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
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
