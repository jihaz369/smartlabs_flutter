import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class WarningBox extends StatelessWidget {
  final List<String> warnings;
  const WarningBox({super.key, required this.warnings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CyberColors.error.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CyberColors.error.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('⚠ WARNINGS', style: CyberTypography.titleMedium.copyWith(color: CyberColors.error)),
          const SizedBox(height: 8),
          ...warnings.map((w) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text('• $w', style: CyberTypography.bodyMedium),
          )),
        ],
      ),
    );
  }
}
