import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class ValueCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const ValueCard({super.key, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CyberColors.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: CyberTypography.labelMedium),
          const SizedBox(height: 8),
          Text(value, style: CyberTypography.valueDisplay.copyWith(color: color)),
        ],
      ),
    );
  }
}
