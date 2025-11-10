
import 'package:flutter/material.dart';
import 'info_card.dart';

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          InfoCard(title: 'Market News', child: Text('Latest headlines...')),
          InfoCard(title: 'Crypto', child: Text('BTC breaks above...')),
          InfoCard(title: 'Forex', child: Text('EUR/USD signals...')),
        ],
      ),
    );
  }
}
