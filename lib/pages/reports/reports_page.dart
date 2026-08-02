import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: CyberColors.gradientDark),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Engineering Reports', style: CyberTypography.displayMedium),
            const SizedBox(height: 24),
            Expanded(
              child: GlassPanel(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assessment, size: 64, color: CyberColors.textMuted.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text('No reports yet', style: CyberTypography.headlineMedium),
                      const SizedBox(height: 8),
                      Text('Generate PDF reports from any calculator module.', style: CyberTypography.bodyLarge, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
