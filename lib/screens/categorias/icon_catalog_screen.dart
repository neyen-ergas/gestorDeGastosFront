import 'package:flutter/material.dart';
import '../../icons/icon_utils.dart';

class IconCatalogScreen extends StatelessWidget {
  const IconCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = <String, List<String>>{
      'Cuentas': ['bank','wallet','card','cash','coins','bill','calc','chart','trend_up','percent','savings'],
      'Compras': ['cart','bag','gift','price_tag','store','laptop','phone','camera','watch','shoe','dress'],
      'Comida y bebida': ['beer','burger','pizza','coffee','tea','icecream','fish','bread','bottle'],
      'Casa': ['home','painting','plant','key','clean','wash','sofa','bed','light','tools','drill','toilet','desk','tv','fridge','pan'],
      'Transporte': ['bus','car','bike','subway','train','tram','taxi','scooter','plane','ship','parking'],
      'Salud': ['health','heartbeat','doctor','meds','glasses'],
      'Belleza': ['spa','lipstick','razor'],
      'Educación': ['bell','book','certificate','cap','computer','trophy'],
      'Entretenimiento': ['mic','film','music','popcorn','board','friends','target','ticket'],
      'Familia/Hijos': ['baby','kid','stroller','family'],
      'Mascotas': ['dog','cat','paw'],
      'Deporte/Viaje': ['gym','run','tennis','football','sun','camp','hotel','luggage','beach'],
      'Otros': ['info','question','star','heart'],
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de iconos')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          // Menos columnas => íconos más grandes
          final cols = width < 420 ? 3 : (width < 720 ? 4 : 5);
          final double circle = (width / cols) * 0.55; // diámetro del círculo
          final double iconSize = circle * 0.45;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: groups.entries.map((e) {
              final names = e.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(e.key, style: Theme.of(context).textTheme.titleMedium),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: names.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (_, i) {
                      final name = names[i];
                      return InkWell(
                        borderRadius: BorderRadius.circular(circle / 2),
                        onTap: () => Navigator.pop(context, name),
                        child: Center(
                          child: Container(
                            width: circle,
                            height: circle,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.secondary.withOpacity(.18),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(iconFromName(name), size: iconSize),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
