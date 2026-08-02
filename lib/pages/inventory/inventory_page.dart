import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});
  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: CyberColors.gradientDark),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Inventory Manager', style: CyberTypography.displayMedium),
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
                        hintText: 'Search components...',
                        hintStyle: CyberTypography.bodyLarge.copyWith(color: CyberColors.textMuted),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('ADD COMPONENT'),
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
                      Icon(Icons.inventory_2, size: 64, color: CyberColors.textMuted.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text('No components yet', style: CyberTypography.headlineMedium),
                      const SizedBox(height: 8),
                      Text('Add components to your inventory to get AI recommendations.', style: CyberTypography.bodyLarge, textAlign: TextAlign.center),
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
