import 'package:flutter/material.dart';

class CategoriaChip extends StatelessWidget {
  final String text;
  const CategoriaChip(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Chip(
      label: Text(text),
      backgroundColor: cs.secondary.withOpacity(0.15),
      side: BorderSide.none,
      labelStyle: TextStyle(color: cs.onSecondaryContainer),
    );
  }
}
