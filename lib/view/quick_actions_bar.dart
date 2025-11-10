
import 'package:flutter/material.dart';

class QuickActionsBar extends StatelessWidget {
  final void Function()? onTrade;
  final void Function()? onSignals;
  final void Function()? onPortfolio;
  final void Function()? onNews;

  const QuickActionsBar({
    super.key,
    this.onTrade,
    this.onSignals,
    this.onPortfolio,
    this.onNews,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surface,
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          children: [
            Expanded(child: FilledButton.icon(onPressed: onTrade, icon: const Icon(Icons.auto_graph), label: const Text('Trade'))),
            const SizedBox(width: 8),
            Expanded(child: FilledButton.icon(onPressed: onSignals, icon: const Icon(Icons.multiline_chart), label: const Text('Signals'))),
            const SizedBox(width: 8),
            Expanded(child: FilledButton.icon(onPressed: onPortfolio, icon: const Icon(Icons.pie_chart_outline), label: const Text('Portfolio'))),
            const SizedBox(width: 8),
            Expanded(child: FilledButton.icon(onPressed: onNews, icon: const Icon(Icons.newspaper), label: const Text('News'))),
          ],
        ),
      ),
    );
  }
}
