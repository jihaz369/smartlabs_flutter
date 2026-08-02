import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';
import '../../widgets/value_card.dart';
import '../../widgets/chart_panel.dart';
import '../../widgets/warning_box.dart';
import '../../core/graph/graph_engine.dart';
import '../../core/utils/utils.dart';
import '../../services/pdf_service.dart';

class MosfetStudioPage extends StatefulWidget {
  const MosfetStudioPage({super.key});

  @override
  State<MosfetStudioPage> createState() => _MosfetStudioPageState();
}

class _MosfetStudioPageState extends State<MosfetStudioPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Input controllers
  final _vInCtrl = TextEditingController(text: '12');
  final _vOutCtrl = TextEditingController(text: '5');
  final _currentCtrl = TextEditingController(text: '5');
  final _freqCtrl = TextEditingController(text: '20000');
  final _rdsOnCtrl = TextEditingController(text: '0.014');
  final _qgCtrl = TextEditingController(text: '63');
  final _rthCtrl = TextEditingController(text: '1.5');
  final _rthAmbCtrl = TextEditingController(text: '62');

  double _conductionLoss = 0;
  double _switchingLoss = 0;
  double _totalLoss = 0;
  double _junctionTemp = 0;
  double _efficiency = 0;
  int _gateResistor = 15;
  List<String> _warnings = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _calculate();
  }

  void _calculate() {
    final vIn = double.tryParse(_vInCtrl.text) ?? 0;
    final vOut = double.tryParse(_vOutCtrl.text) ?? 0;
    final current = double.tryParse(_currentCtrl.text) ?? 0;
    final freq = double.tryParse(_freqCtrl.text) ?? 0;
    final rdsOn = double.tryParse(_rdsOnCtrl.text) ?? 0;
    final qg = double.tryParse(_qgCtrl.text) ?? 0;
    final rth = double.tryParse(_rthCtrl.text) ?? 0;
    final rthAmb = double.tryParse(_rthAmbCtrl.text) ?? 0;

    setState(() {
      _conductionLoss = current * current * rdsOn;
      _switchingLoss = 0.5 * vIn * current * qg * 1e-9 * freq;
      _totalLoss = _conductionLoss + _switchingLoss;
      _junctionTemp = 25 + _totalLoss * (rth + rthAmb);
      _efficiency = (vOut * current) / (vIn * current + _totalLoss) * 100;
      _gateResistor = (10 + 50 / qg).clamp(5, 100).toInt();

      _warnings = [];
      if (_junctionTemp > 100) _warnings.add('Junction temperature exceeds 100°C. Add heatsink.');
      if (rdsOn > 0.1) _warnings.add('High RDS(on) will cause significant conduction losses.');
      if (freq > 100000 && qg > 50) _warnings.add('High gate charge at high frequency. Consider faster driver.');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MOSFET Studio'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: CyberColors.neonCyan,
          labelColor: CyberColors.neonCyan,
          unselectedLabelColor: CyberColors.textMuted,
          tabs: const [
            Tab(text: 'Calculator'),
            Tab(text: 'SOA Curve'),
            Tab(text: 'Thermal'),
            Tab(text: 'Switching'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf, color: CyberColors.neonCyan),
            onPressed: _exportPdf,
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCalculatorTab(),
          _buildSoaTab(),
          _buildThermalTab(),
          _buildSwitchingTab(),
        ],
      ),
    );
  }

  Widget _buildCalculatorTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInputGrid(),
          const SizedBox(height: 24),
          _buildResultsPanel(),
          if (_warnings.isNotEmpty) ...[
            const SizedBox(height: 16),
            WarningBox(warnings: _warnings),
          ],
        ],
      ),
    );
  }

  Widget _buildInputGrid() {
    return GlassPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Input Parameters', style: CyberTypography.headlineMedium),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildInputField('Input Voltage (V)', _vInCtrl, 'V'),
              _buildInputField('Output Voltage (V)', _vOutCtrl, 'V'),
              _buildInputField('Load Current (A)', _currentCtrl, 'A'),
              _buildInputField('Switching Frequency (Hz)', _freqCtrl, 'Hz'),
              _buildInputField('RDS(on) (Ω)', _rdsOnCtrl, 'Ω'),
              _buildInputField('Total Gate Charge (nC)', _qgCtrl, 'nC'),
              _buildInputField('Rth(j-c) (°C/W)', _rthCtrl, '°C/W'),
              _buildInputField('Rth(c-a) (°C/W)', _rthAmbCtrl, '°C/W'),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('CALCULATE'),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller, String unit) {
    return SizedBox(
      width: 280,
      child: TextField(
        controller: controller,
        style: CyberTypography.bodyLarge,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          suffixText: unit,
        ),
      ),
    );
  }

  Widget _buildResultsPanel() {
    return GlassPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Results', style: CyberTypography.headlineMedium),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              ValueCard(label: 'Conduction Loss', value: AppUtils.formatPower(_conductionLoss), color: CyberColors.neonOrange),
              ValueCard(label: 'Switching Loss', value: AppUtils.formatPower(_switchingLoss), color: CyberColors.neonMagenta),
              ValueCard(label: 'Total Loss', value: AppUtils.formatPower(_totalLoss), color: CyberColors.error),
              ValueCard(label: 'Junction Temp', value: AppUtils.formatTemperature(_junctionTemp), color: _junctionTemp > 100 ? CyberColors.error : CyberColors.neonGreen),
              ValueCard(label: 'Efficiency', value: '${_efficiency.toStringAsFixed(2)}%', color: CyberColors.neonCyan),
              ValueCard(label: 'Gate Resistor', value: '$_gateResistor Ω', color: CyberColors.neonPurple),
            ],
          ),
          const SizedBox(height: 16),
          _buildRecommendationPanel(),
        ],
      ),
    );
  }

  Widget _buildRecommendationPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CyberColors.neonGreen.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CyberColors.neonGreen.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('💡 Recommendations', style: CyberTypography.titleMedium.copyWith(color: CyberColors.neonGreen)),
          const SizedBox(height: 8),
          Text('• Gate Driver: ${double.tryParse(_vInCtrl.text) != null && double.parse(_vInCtrl.text) < 10 ? "TC4420 (logic-level)" : "UCC27511"}',
              style: CyberTypography.bodyMedium),
          Text('• Flyback Diode: ${(double.tryParse(_currentCtrl.text) ?? 0) > 5 ? "MBR20100" : "SS34"}',
              style: CyberTypography.bodyMedium),
          Text('• Heatsink required if Tj > 80°C', style: CyberTypography.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildSoaTab() {
    final soaPoints = GraphEngine.soaCurve(100, 50, 150);
    return ChartPanel(
      title: 'Safe Operating Area (SOA)',
      xLabel: 'VDS (V)',
      yLabel: 'ID (A)',
      points: soaPoints,
      color: CyberColors.neonCyan,
    );
  }

  Widget _buildThermalTab() {
    final thermalPoints = GraphEngine.thermalCurve(1.5, 62);
    return ChartPanel(
      title: 'Thermal Impedance Curve',
      xLabel: 'Time (s)',
      yLabel: 'Rth (°C/W)',
      points: thermalPoints,
      color: CyberColors.neonOrange,
    );
  }

  Widget _buildSwitchingTab() {
    return Center(
      child: GlassPanel(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.show_chart, size: 64, color: CyberColors.neonMagenta.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text('Switching Waveform', style: CyberTypography.headlineMedium),
            const SizedBox(height: 8),
            Text('Import oscilloscope capture or simulate switching behavior.',
                style: CyberTypography.bodyLarge, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Future<void> _exportPdf() async {
    final pdfService = PdfService();
    await pdfService.generateAndShare(
      title: 'MOSFET Studio Analysis',
      module: 'MOSFET Studio',
      inputs: {
        'Input Voltage': '${_vInCtrl.text} V',
        'Output Voltage': '${_vOutCtrl.text} V',
        'Load Current': '${_currentCtrl.text} A',
        'Frequency': '${_freqCtrl.text} Hz',
        'RDS(on)': '${_rdsOnCtrl.text} Ω',
        'Gate Charge': '${_qgCtrl.text} nC',
      },
      results: {
        'Conduction Loss': AppUtils.formatPower(_conductionLoss),
        'Switching Loss': AppUtils.formatPower(_switchingLoss),
        'Total Loss': AppUtils.formatPower(_totalLoss),
        'Junction Temperature': AppUtils.formatTemperature(_junctionTemp),
        'Efficiency': '${_efficiency.toStringAsFixed(2)}%',
        'Gate Resistor': '$_gateResistor Ω',
      },
      warnings: _warnings,
      recommendations: [
        'Gate Driver: ${double.tryParse(_vInCtrl.text) != null && double.parse(_vInCtrl.text) < 10 ? "TC4420" : "UCC27511"}',
        'Flyback Diode: ${(double.tryParse(_currentCtrl.text) ?? 0) > 5 ? "MBR20100" : "SS34"}',
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _vInCtrl.dispose();
    _vOutCtrl.dispose();
    _currentCtrl.dispose();
    _freqCtrl.dispose();
    _rdsOnCtrl.dispose();
    _qgCtrl.dispose();
    _rthCtrl.dispose();
    _rthAmbCtrl.dispose();
    super.dispose();
  }
}
