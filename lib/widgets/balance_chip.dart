import 'package:flutter/material.dart';
import 'amount_text.dart';

class BalanceChip extends StatelessWidget {
  final double balance;
  const BalanceChip({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.balance, size: 18),
          const SizedBox(width: 8),
          const Text('Balance'),
          const SizedBox(width: 6),
          AmountText(balance, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
