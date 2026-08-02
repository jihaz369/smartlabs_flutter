import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class GlassPanelWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final EdgeInsetsGeometry padding;

  const GlassPanelWidget({super.key, required this.title, required this.child, this.padding = const EdgeInsets.all(20)});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: CyberColors.bgSurface.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CyberColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: CyberTypography.headlineMedium),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
