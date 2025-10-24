import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../api/gasto_api.dart';
import '../../models/gasto.dart';
import 'package:intl/intl.dart';

class BalanceScreen extends StatefulWidget {
  const BalanceScreen({super.key});

  @override
  State<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends State<BalanceScreen> {
  final _api = GastoApi();
  late Future<List<Gasto>> _future;
  final _fmt = NumberFormat.currency(locale: 'es_AR', symbol: r'$');

  @override
  void initState() {
    super.initState();
    _future = _api.getAll();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final palette = [
      cs.secondary,
      cs.tertiary,
      cs.primary,
      cs.error,
      cs.surfaceVariant,
      cs.outline,
      cs.inversePrimary,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Balance (Gastos reales)')),
      body: FutureBuilder<List<Gasto>>(
        future: _future,
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final gastos = snap.data ?? [];
          if (gastos.isEmpty) return const Center(child: Text('Sin datos de gastos'));

          final Map<String, double> porCat = {};
          double total = 0;
          for (final g in gastos) {
            final key = g.categoria?.name ?? 'Sin categoría';
            porCat.update(key, (v) => v + g.price, ifAbsent: () => g.price);
            total += g.price;
          }

          final entries = porCat.entries.toList()..sort((a,b) => b.value.compareTo(a.value));
          const topN = 8;
          final top = entries.take(topN).toList();
          final otros = entries.skip(topN).fold<double>(0, (s,e)=>s+e.value);
          if (otros > 0) top.add(MapEntry('Otros', otros));

          final sections = <PieChartSectionData>[];
          for (var i = 0; i < top.length; i++) {
            sections.add(PieChartSectionData(
              value: top[i].value,
              color: palette[i % palette.length],
              title: '',
            ));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cs.surfaceVariant.withOpacity(.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 240, child: PieChart(PieChartData(
                      sections: sections, sectionsSpace: 2, centerSpaceRadius: 70,
                    ))),
                    const SizedBox(height: 12),
                    Text('Total gastado', style: TextStyle(color: cs.onSurfaceVariant)),
                    Text(_fmt.format(total),
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ...top.map((e) {
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.label_outline),
                    title: Text(e.key),
                    subtitle: Text('${((e.value/total)*100).toStringAsFixed(0)} %'),
                    trailing: Text(_fmt.format(e.value)),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
