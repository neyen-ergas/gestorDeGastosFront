import 'package:flutter/material.dart';
import '../../api/gasto_api.dart';
import '../../models/gasto.dart';
import '../../models/categoria.dart';
import '../../widgets/categoria_dropdown.dart';

class NewGastoDialog extends StatefulWidget {
  const NewGastoDialog({super.key});

  @override
  State<NewGastoDialog> createState() => _NewGastoDialogState();
}

class _NewGastoDialogState extends State<NewGastoDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _desc = TextEditingController();
  final _price = TextEditingController();
  Categoria? _categoria;
  final _api = GastoApi();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo gasto'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.edit_outlined),
              ),
              validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _desc,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                prefixIcon: Icon(Icons.notes_outlined),
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio',
                prefixIcon: Icon(Icons.attach_money),
              ),
              validator: (v) =>
                (double.tryParse((v ?? '').replaceAll(',', '.')) == null)
                  ? 'Número inválido'
                  : null,
            ),
            const SizedBox(height: 12),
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
            final price = double.parse(_price.text.replaceAll(',', '.'));
            final gasto = Gasto(
              name: _name.text,
              description: _desc.text,
              price: price,
              categoria: _categoria,
            );
            final created = await _api.create(gasto);
            if (context.mounted) Navigator.pop(context, created);
          },
          icon: const Icon(Icons.check),
          label: const Text('Guardar'),
        ),
      ],
    );
  }
}
