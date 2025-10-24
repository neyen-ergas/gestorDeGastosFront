import 'package:flutter/material.dart';
import '../../api/ingreso_api.dart';
import '../../models/ingreso.dart';
import '../../widgets/amount_text.dart';
import '../../widgets/category_icon.dart';
import 'new_ingreso_sheet.dart';

class IngresosScreen extends StatefulWidget {
  const IngresosScreen({super.key});

  @override
  State<IngresosScreen> createState() => _IngresosScreenState();
}

class _IngresosScreenState extends State<IngresosScreen> {
  final _api = IngresoApi();
  late Future<List<Ingreso>> _future;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getAll();
  }

  Future<void> _add() async {
    final created = await showModalBottomSheet<Ingreso?>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const NewIngresoSheet(),
    );
    if (created != null) setState(() => _future = _api.getAll());
  }

  Future<void> _delete(int id) async {
    await _api.delete(id);
    setState(() => _future = _api.getAll());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ingresos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
            child: SearchBar(
              hintText: 'Buscar por descripción o categoría',
              leading: const Icon(Icons.search),
              onChanged: (v) => setState(() => _query = v.trim()),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Ingreso>>(
              future: _future,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
                var items = snap.data ?? [];
                if (_query.isNotEmpty) {
                  final q = _query.toLowerCase();
                  items = items.where((e) =>
                    e.descripcion.toLowerCase().contains(q) ||
                    (e.categoria?.name.toLowerCase() ?? '').contains(q)).toList();
                }
                if (items.isEmpty) return const Center(child: Text('Sin ingresos'));
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (_, i) {
                    final e = items[i];
                    return Card(
                      child: ListTile(
                        leading: CategoryAvatar(e.categoria),
                        title: Text(e.descripcion, style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(e.fecha.toIso8601String().split('T').first),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            AmountText(e.monto),
                            IconButton(icon: const Icon(Icons.delete_outline), onPressed: e.id == null ? null : () => _delete(e.id!)),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
    );
  }
}
