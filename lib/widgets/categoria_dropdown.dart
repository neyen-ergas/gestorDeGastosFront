import 'package:flutter/material.dart';
import '../api/categoria_api.dart';
import '../models/categoria.dart';
import '../icons/icon_utils.dart';

class CategoriaDropdown extends StatefulWidget {
  final Categoria? initial;
  final void Function(Categoria?) onChanged;

  const CategoriaDropdown({super.key, this.initial, required this.onChanged});

  @override
  State<CategoriaDropdown> createState() => _CategoriaDropdownState();
}

class _CategoriaDropdownState extends State<CategoriaDropdown> {
  final _api = CategoriaApi();
  late Future<List<Categoria>> _future;
  Categoria? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initial;
    _future = _api.getAll();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Categoria>>(
      future: _future,
      builder: (context, snap) {
        if (!snap.hasData) {
          return const LinearProgressIndicator(minHeight: 2);
        }
        final cats = snap.data!;
        return DropdownButtonFormField<Categoria>(
          value: _selected,
          items: cats.map((c) => DropdownMenuItem(
            value: c,
            child: Row(
              children: [
                CircleAvatar(radius: 10,
                  backgroundColor: (c.color!=null)? Color(int.parse(c.color!, radix: 16)).withOpacity(.25) : null,
                  child: Icon(iconFromName(c.icon), size: 14)),
                const SizedBox(width: 8),
                Text(c.name),
              ],
            ),
          )).toList(),
          onChanged: (c) { setState(() => _selected = c); widget.onChanged(c); },
          decoration: const InputDecoration(labelText: 'Categoría', prefixIcon: Icon(Icons.category_outlined)),
        );
      },
    );
  }
}
