import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';

class DatasheetBrowserPage extends StatelessWidget {
  const DatasheetBrowserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: CyberColors.gradientDark),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Datasheet Intelligence', style: CyberTypography.displayMedium),
            const SizedBox(height: 16),
            GlassPanel(
              child: Row(
                children: [
                  const Icon(Icons.search, color: CyberColors.textMuted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      style: CyberTypography.bodyLarge,
                      decoration: InputDecoration(
                        hintText: 'Search datasheets...',
                        hintStyle: CyberTypography.bodyLarge.copyWith(color: CyberColors.textMuted),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.upload_file),
                    label: const Text('IMPORT PDF'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GlassPanel(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.article, size: 64, color: CyberColors.textMuted.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text('No datasheets imported', style: CyberTypography.headlineMedium),
                      const SizedBox(height: 8),
                      Text('Import PDF datasheets to extract parameters and images.', style: CyberTypography.bodyLarge, textAlign: TextAlign.center),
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
