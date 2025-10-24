import 'package:flutter/material.dart';
import 'gastos/gastos_screen.dart';
import 'ingresos/ingresos_screen.dart';
import 'categorias/categorias_screen.dart';
import 'balance/balance_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  final _pages = const [
    GastosScreen(),
    IngresosScreen(),
    CategoriasScreen(),
    BalanceScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.money_off), label: 'Gastos'),
          NavigationDestination(icon: Icon(Icons.attach_money), label: 'Ingresos'),
          NavigationDestination(icon: Icon(Icons.category), label: 'Categorías'),
          NavigationDestination(icon: Icon(Icons.pie_chart), label: 'Balance'),
        ],
      ),
    );
  }
}
