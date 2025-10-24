import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AmountText extends StatelessWidget {
  final double value;
  final bool positiveIsPrimary;
  const AmountText(this.value, {super.key, this.positiveIsPrimary = true});

  @override
  Widget build(BuildContext context) {
    final f = NumberFormat.currency(locale: 'es_AR', symbol: r'$');
    final cs = Theme.of(context).colorScheme;
    final isPos = value >= 0;
    final color = isPos
        ? (positiveIsPrimary ? cs.primary : cs.tertiary)
        : cs.error;
    return Text(
      f.format(value),
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}
