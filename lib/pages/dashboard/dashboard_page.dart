import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';
import '../../widgets/smart_card.dart';
import '../calculators/mosfet/mosfet_studio_page.dart';
import '../calculators/lcr/lcr_lab_page.dart';
import '../inventory/inventory_page.dart';
import '../ai/ai_advisor_page.dart';
import '../datasheets/datasheet_browser_page.dart';
import '../reports/reports_page.dart';
import '../settings/settings_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.dashboard_outlined, label: 'Dashboard', selectedIcon: Icons.dashboard),
    _NavItem(icon: Icons.inventory_2_outlined, label: 'Inventory', selectedIcon: Icons.inventory_2),
    _NavItem(icon: Icons.article_outlined, label: 'Datasheets', selectedIcon: Icons.article),
    _NavItem(icon: Icons.psychology_outlined, label: 'AI Advisor', selectedIcon: Icons.psychology),
    _NavItem(icon: Icons.assessment_outlined, label: 'Reports', selectedIcon: Icons.assessment),
    _NavItem(icon: Icons.settings_outlined, label: 'Settings', selectedIcon: Icons.settings),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 72,
            color: CyberColors.bgSurface,
            child: Column(
              children: [
                const SizedBox(height: 16),
                _buildLogo(),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView.builder(
                    itemCount: _navItems.length,
                    itemBuilder: (context, index) => _buildNavItem(index),
                  ),
                ),
              ],
            ),
          ),
          // Main content
          Expanded(
            child: _buildPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: CyberColors.gradientCyan,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.memory, color: Colors.black, size: 28),
    );
  }

  Widget _buildNavItem(int index) {
    final item = _navItems[index];
    final isSelected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Tooltip(
        message: item.label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => setState(() => _selectedIndex = index),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isSelected ? CyberColors.neonCyan.withOpacity(0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: isSelected
                    ? Border.all(color: CyberColors.neonCyan, width: 1.5)
                    : null,
              ),
              child: Icon(
                isSelected ? item.selectedIcon : item.icon,
                color: isSelected ? CyberColors.neonCyan : CyberColors.textMuted,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPage() {
    switch (_selectedIndex) {
      case 0:
        return const _DashboardContent();
      case 1:
        return const InventoryPage();
      case 2:
        return const DatasheetBrowserPage();
      case 3:
        return const AIAdvisorPage();
      case 4:
        return const ReportsPage();
      case 5:
        return const SettingsPage();
      default:
        return const _DashboardContent();
    }
  }
}

class _NavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  const _NavItem({required this.icon, required this.label, required this.selectedIcon});
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: CyberColors.gradientDark),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildSearchBar(),
                  const SizedBox(height: 24),
                  _buildQuickStats(),
                  const SizedBox(height: 24),
                  Text('Modules', style: CyberTypography.headlineMedium),
                  const SizedBox(height: 16),
                  _buildModuleGrid(context),
                  const SizedBox(height: 24),
                  _buildRecentActivity(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SmartLab AI', style: CyberTypography.displayMedium.copyWith(color: CyberColors.neonCyan)),
            Text('Ultimate v11.0', style: CyberTypography.titleMedium.copyWith(color: CyberColors.textMuted)),
          ],
        ),
        GlassPanel(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: CyberColors.neonGreen,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text('Laboratory Active', style: CyberTypography.labelMedium.copyWith(color: CyberColors.neonGreen)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return GlassPanel(
      child: Row(
        children: [
          const Icon(Icons.search, color: CyberColors.textMuted),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              style: CyberTypography.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Search components, calculations, datasheets...',
                hintStyle: CyberTypography.bodyLarge.copyWith(color: CyberColors.textMuted),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.mic, color: CyberColors.neonCyan),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        _buildStatCard('Components', '1,247', CyberColors.neonCyan, Icons.memory),
        _buildStatCard('Projects', '23', CyberColors.neonMagenta, Icons.folder_open),
        _buildStatCard('Calculations', '156', CyberColors.neonGreen, Icons.calculate),
        _buildStatCard('Datasheets', '89', CyberColors.neonOrange, Icons.article),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, Color color, IconData icon) {
    return Expanded(
      child: GlassCard(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 12),
            Text(value, style: CyberTypography.valueDisplay.copyWith(color: color)),
            const SizedBox(height: 4),
            Text(label, style: CyberTypography.labelMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleGrid(BuildContext context) {
    final modules = [
      _ModuleData('MOSFET Studio', 'Power transistor analysis', Icons.electrical_services, CyberColors.neonCyan, const MosfetStudioPage()),
      _ModuleData('LCR Laboratory', 'Impedance & resonance', Icons.waves, CyberColors.neonMagenta, const LcrLabPage()),
      _ModuleData('LED Designer', 'Optical & thermal design', Icons.lightbulb, CyberColors.neonYellow, null),
      _ModuleData('RF Designer', 'Smith chart & matching', Icons.wifi_tethering, CyberColors.neonPurple, null),
      _ModuleData('Power Electronics', 'Converters & topologies', Icons.power, CyberColors.neonGreen, null),
      _ModuleData('Oscilloscope', 'Signal analysis', Icons.oscilloscope, CyberColors.neonOrange, null),
      _ModuleData('PCB Utilities', 'Trace & via calculators', Icons.developer_board, CyberColors.textSecondary, null),
      _ModuleData('AI Advisor', 'Smart recommendations', Icons.psychology, CyberColors.neonCyan, const AIAdvisorPage()),
    ];

    return StaggeredGrid.count(
      crossAxisCount: 4,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: modules.map((m) => StaggeredGridTile.fit(
        crossAxisCellCount: m.title == 'MOSFET Studio' || m.title == 'LCR Laboratory' ? 2 : 1,
        child: SmartCard(
          title: m.title,
          subtitle: m.subtitle,
          icon: m.icon,
          accentColor: m.accentColor,
          onTap: m.page != null
              ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => m.page!))
              : () => _showComingSoon(context),
        ),
      )).toList(),
    );
  }

  Widget _buildRecentActivity() {
    return GlassPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent Activity', style: CyberTypography.headlineMedium),
          const SizedBox(height: 16),
          _buildActivityItem('MOSFET analysis: IRLZ44N @ 12V', '2 min ago', CyberColors.neonCyan),
          _buildActivityItem('LCR sweep: 10µH inductor', '15 min ago', CyberColors.neonMagenta),
          _buildActivityItem('Added 50x 100nF capacitors to inventory', '1 hour ago', CyberColors.neonGreen),
          _buildActivityItem('Generated PDF report: Buck Converter Design', '3 hours ago', CyberColors.neonOrange),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String text, String time, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: CyberTypography.bodyMedium)),
          Text(time, style: CyberTypography.labelMedium),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Module coming in next update')),
    );
  }
}

class _ModuleData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Widget? page;
  _ModuleData(this.title, this.subtitle, this.icon, this.accentColor, this.page);
}
