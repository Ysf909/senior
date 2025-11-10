
import 'package:flutter/material.dart';
import 'info_card.dart';

class TradeView extends StatelessWidget {
  const TradeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const InfoCard(title: 'Select Trading Type', child: Text('Long / Short / Scalper')),
          const SizedBox(height: 4),
          const InfoCard(title: 'Select Model', child: Text('3M / ICAT ...')),
          const SizedBox(height: 4),
          InfoCard(
            title: 'Trade Prediction',
            trailing: Chip(
              label: const Text('Prediction Generated'),
              backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(.2),
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
            child: const Text('Entry / SL / TP ...'),
          ),
        ],
      ),
    );
  }
}
