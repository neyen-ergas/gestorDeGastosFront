import 'package:flutter/material.dart';
import '../icons/icon_utils.dart';
import '../models/categoria.dart';

class CategoryAvatar extends StatelessWidget {
  final Categoria? categoria;
  const CategoryAvatar(this.categoria, {super.key});

  @override
  Widget build(BuildContext context) {
    final base = colorFromHex(categoria?.color) ??
        Theme.of(context).colorScheme.secondary.withOpacity(.35);
    return CircleAvatar(
      radius: 20,
      backgroundColor: base.withOpacity(.25),
      child: Icon(iconFromName(categoria?.icon)),
    );
  }
}
