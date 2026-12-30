import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state.dart';
import '../widgets/summary_card.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final total = provider.totalExpense;
    final byCategory = provider.categoryTotals;

    return Scaffold(
      appBar: AppBar(title: const Text('Summary')),
      body: provider.expenses.isEmpty
          ? const EmptyState(
              message: 'Add expenses to see a summary',
            )
          : ListView(
              children: [
                SummaryCard(
                  total: total,
                  thisMonth: total,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    'By Category',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                for (final entry in byCategory.entries)
                  _CategoryRow(
                    category: entry.key,
                    amount: entry.value,
                    total: total,
                  ),
              ],
            ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final String category;
  final double amount;
  final double total;

  const _CategoryRow({
    required this.category,
    required this.amount,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final percent = total > 0 ? amount / total : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(category)),
              Text(
                '${formatAmount(amount)} (${(percent * 100).toStringAsFixed(0)}%)',
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: percent,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
