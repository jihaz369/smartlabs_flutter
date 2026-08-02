import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class RecommendationBox extends StatelessWidget {
  final List<String> recommendations;
  const RecommendationBox({super.key, required this.recommendations});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CyberColors.neonGreen.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CyberColors.neonGreen.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('💡 RECOMMENDATIONS', style: CyberTypography.titleMedium.copyWith(color: CyberColors.neonGreen)),
          const SizedBox(height: 8),
          ...recommendations.map((r) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text('• $r', style: CyberTypography.bodyMedium),
          )),
        ],
      ),
    );
  }
}
