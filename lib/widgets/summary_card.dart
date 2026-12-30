import 'package:flutter/material.dart';

import '../utils/formatters.dart';

/// Home screen mela irukkura total card.
class SummaryCard extends StatelessWidget {
  final double total;
  final double thisMonth;

  const SummaryCard({super.key, required this.total, required this.thisMonth});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total Spent',
              style: TextStyle(color: colors.onPrimary.withOpacity(0.8))),
          const SizedBox(height: 4),
          Text(
            formatAmount(total),
            style: TextStyle(
              color: colors.onPrimary,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'This month: ${formatAmount(thisMonth)}',
            style: TextStyle(color: colors.onPrimary),
          ),
        ],
      ),
    );
  }
}
