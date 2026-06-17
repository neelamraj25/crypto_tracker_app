import 'package:flutter/material.dart';

class MarketStatsCard extends StatelessWidget {
  final String label;
  final String value;
  final String? subValue;
  final Color? subValueColor;

  const MarketStatsCard({
    super.key,
    required this.label,
    required this.value,
    this.subValue,
    this.subValueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
          const SizedBox(height: 6),
          Text(value,
              style: theme.textTheme.bodyLarge
                  ?.copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
          if (subValue != null) ...[
            const SizedBox(height: 2),
            Text(subValue!,
                style: TextStyle(
                    color: subValueColor ?? Colors.grey, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ],
      ),
    );
  }
}
