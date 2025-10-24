import 'package:flutter/material.dart';
import '../../api/gasto_api.dart';
import '../../models/gasto.dart';
import '../../widgets/amount_text.dart';
import '../../widgets/category_icon.dart';
import 'new_gasto_sheet.dart';

class GastosScreen extends StatefulWidget {
  const GastosScreen({super.key});

  @override
  State<GastosScreen> createState() => _GastosScreenState();
}

class _GastosScreenState extends State<GastosScreen> {
  final _api = GastoApi();
  late Future<List<Gasto>> _future;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getAll();
  }

  Future<void> _add() async {
    final created = await showModalBottomSheet<Gasto?>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const NewGastoSheet(),
    );
    if (created != null) setState(() => _future = _api.getAll());
  }

  Future<void> _delete(int id) async {
    await _api.delete(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gasto eliminado')));
    }
    setState(() => _future = _api.getAll());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gastos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
            child: SearchBar(
              hintText: 'Buscar por nombre, descripción o categoría',
              leading: const Icon(Icons.search),
              onChanged: (v) => setState(() => _query = v.trim()),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Gasto>>(
              future: _future,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
                var items = snap.data ?? [];
                if (_query.isNotEmpty) {
                  final q = _query.toLowerCase();
                  items = items.where((g) =>
                    g.name.toLowerCase().contains(q) ||
                    g.description.toLowerCase().contains(q) ||
                    (g.categoria?.name.toLowerCase() ?? '').contains(q)).toList();
                }
                if (items.isEmpty) return const Center(child: Text('Sin gastos'));
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (_, i) {
                    final g = items[i];
                    final cat = g.categoria;
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        child: Row(
                          children: [
                            CategoryAvatar(cat),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(g.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                                  if (g.description.isNotEmpty)
                                    Text(g.description, style: Theme.of(context).textTheme.bodySmall),
                                  if (cat?.name != null) Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Wrap(spacing: 6, runSpacing: -8, children: [Chip(label: Text(cat!.name))]),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                AmountText(g.price, positiveIsPrimary: false),
                                IconButton(
                                  tooltip: 'Eliminar',
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: g.id == null ? null : () => _delete(g.id!),
                                )
                              ],
                            ),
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
