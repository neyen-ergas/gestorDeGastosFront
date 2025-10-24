import 'package:flutter/material.dart';
import '../../api/gasto_api.dart';
import '../../models/gasto.dart';
import '../../models/categoria.dart';
import '../../widgets/categoria_dropdown.dart';

class NewGastoSheet extends StatefulWidget {
  const NewGastoSheet({super.key});

  @override
  State<NewGastoSheet> createState() => _NewGastoSheetState();
}

class _NewGastoSheetState extends State<NewGastoSheet> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _desc = TextEditingController();
  final _price = TextEditingController();
  Categoria? _categoria;
  final _api = GastoApi();

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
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
                Text('Añadir gasto', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(labelText: 'Nombre', prefixIcon: Icon(Icons.edit_outlined)),
                  validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _desc,
                  decoration: const InputDecoration(labelText: 'Descripción', prefixIcon: Icon(Icons.notes_outlined)),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _price,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Precio', prefixIcon: Icon(Icons.attach_money)),
                  validator: (v) => (double.tryParse((v ?? '').replaceAll(',', '.')) == null) ? 'Número inválido' : null,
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
                          final price = double.parse(_price.text.replaceAll(',', '.'));
                          final gasto = Gasto(name: _name.text, description: _desc.text, price: price, categoria: _categoria);
                          final created = await _api.create(gasto);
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
