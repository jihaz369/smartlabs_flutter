import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: CyberColors.gradientDark),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: CyberTypography.displayMedium),
            const SizedBox(height: 24),
            _buildSettingTile('Theme', 'Dark (Cyberpunk)', Icons.palette),
            _buildSettingTile('Units', 'Metric (SI)', Icons.straighten),
            _buildSettingTile('Database', 'SQLite local', Icons.storage),
            _buildSettingTile('AI Model', 'Local inference', Icons.model_training),
            _buildSettingTile('Notifications', 'Enabled', Icons.notifications),
            _buildSettingTile('About', 'SmartLab AI Ultimate v11.0', Icons.info),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(String title, String subtitle, IconData icon) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(icon, color: CyberColors.neonCyan, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: CyberTypography.titleMedium),
                Text(subtitle, style: CyberTypography.bodyMedium),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: CyberColors.textMuted),
        ],
      ),
    );
  }
}
