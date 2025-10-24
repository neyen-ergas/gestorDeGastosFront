import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import '../../api/categoria_api.dart';
import '../../models/categoria.dart';
import '../../icons/icon_utils.dart';
import 'icon_catalog_screen.dart';

class CategoriasScreen extends StatefulWidget {
  const CategoriasScreen({super.key});

  @override
  State<CategoriasScreen> createState() => _CategoriasScreenState();
}

class _CategoriasScreenState extends State<CategoriasScreen>
    with SingleTickerProviderStateMixin {
  final _api = CategoriaApi();
  late Future<List<Categoria>> _future;
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _future = _api.getAll();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  Future<void> _addCategoria() async {
    final res = await showDialog<Categoria?>(
      context: context,
      builder: (_) => const _NewCategoriaDialog(),
    );
    if (res != null) {
      await _api.create(res);
      if (mounted) {
        setState(() => _future = _api.getAll());
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Categoría creada')));
      }
    }
  }

  Future<void> _deleteCategoria(int id) async {
    await _api.delete(id);
    if (mounted) setState(() => _future = _api.getAll());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categorías'),
        bottom:
            TabBar(controller: _tab, tabs: const [Tab(text: 'GASTOS'), Tab(text: 'INGRESOS')]),
      ),
      body: FutureBuilder<List<Categoria>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final items = snap.data ?? [];
          if (items.isEmpty) return const Center(child: Text('Sin categorías'));
          return TabBarView(
            controller: _tab,
            children: [
              _Grid(items, onDelete: _deleteCategoria),
              _Grid(items, onDelete: _deleteCategoria),
            ],
          );
        },
      ),
      floatingActionButton:
          FloatingActionButton(onPressed: _addCategoria, child: const Icon(Icons.add)),
    );
  }
}

class _Grid extends StatelessWidget {
  final List<Categoria> items;
  final void Function(int id)? onDelete;
  const _Grid(this.items, {this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: .9,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final c = items[i];
        final bg = (c.color != null)
            ? Color(int.parse(c.color!, radix: 16)).withOpacity(.25)
            : Theme.of(context).colorScheme.secondary.withOpacity(.18);
        return GestureDetector(
          onLongPress: c.id == null ? null : () => onDelete?.call(c.id!),
          child: Column(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
                child: Icon(iconFromName(c.icon)),
              ),
              const SizedBox(height: 6),
              Text(c.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        );
      },
    );
  }
}

class _NewCategoriaDialog extends StatefulWidget {
  const _NewCategoriaDialog();

  @override
  State<_NewCategoriaDialog> createState() => _NewCategoriaDialogState();
}

class _NewCategoriaDialogState extends State<_NewCategoriaDialog> {
  final _ctrl = TextEditingController();
  String? _iconName;
  Color _color = const Color(0xFFBFA3FF);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nueva categoría'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _ctrl,
            decoration: const InputDecoration(
              labelText: 'Nombre',
              prefixIcon: Icon(Icons.edit_outlined),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              // Preview grande del ícono elegido
              Container(
                width: 64,
                height: 64,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: _color.withOpacity(.25),
                  shape: BoxShape.circle,
                ),
                child: Icon(iconFromName(_iconName), size: 34),
              ),
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.apps_rounded),
                  label: Text(_iconName == null ? 'Elegir icono' : _iconName!),
                  onPressed: () async {
                    final icon = await Navigator.push<String?>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const IconCatalogScreen(),
                      ),
                    );
                    if (icon != null) setState(() => _iconName = icon);
                  },
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () async {
                  await ColorPicker(
                    color: _color,
                    onColorChanged: (c) => setState(() => _color = c),
                    width: 36,
                    height: 36,
                    borderRadius: 18,
                    heading: const Text('Color'),
                  ).showPickerDialog(context);
                },
                child: CircleAvatar(backgroundColor: _color, radius: 20),
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            final name = _ctrl.text.trim();
            if (name.isEmpty) return;
            final hex = _color.value.toRadixString(16).padLeft(8, '0'); // ARGB
            Navigator.pop(
              context,
              Categoria(name: name, icon: _iconName, color: hex),
            );
          },
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
