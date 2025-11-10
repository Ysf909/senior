
import 'package:flutter/material.dart';

class TopProfitableUserBar extends StatelessWidget {
  final String name;
  final double profitUsd;
  final String? avatarUrl;
  final VoidCallback? onTap;

  const TopProfitableUserBar({
    super.key,
    required this.name,
    required this.profitUsd,
    this.avatarUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                child: avatarUrl == null ? const Icon(Icons.person) : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Top profitable user', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
              Text('+\$${profitUsd.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
