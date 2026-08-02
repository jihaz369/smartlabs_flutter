import 'dart:math';
import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';
import '../../widgets/value_card.dart';
import '../../widgets/chart_panel.dart';
import '../../core/graph/graph_engine.dart';
import '../../core/utils/utils.dart';

class LcrLabPage extends StatefulWidget {
  const LcrLabPage({super.key});

  @override
  State<LcrLabPage> createState() => _LcrLabPageState();
}

class _LcrLabPageState extends State<LcrLabPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _rCtrl = TextEditingController(text: '1000');
  final _lCtrl = TextEditingController(text: '0.001');
  final _cCtrl = TextEditingController(text: '1e-6');
  final _fCtrl = TextEditingController(text: '1000');

  double _impedance = 0;
  double _phase = 0;
  double _qualityFactor = 0;
  double _dissipationFactor = 0;
  double? _resonanceFreq;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _calculate();
  }

  void _calculate() {
    final r = double.tryParse(_rCtrl.text) ?? 0;
    final l = double.tryParse(_lCtrl.text) ?? 0;
    final c = double.tryParse(_cCtrl.text) ?? 0;
    final f = double.tryParse(_fCtrl.text) ?? 0;
    final omega = 2 * pi * f;

    // Series RLC impedance
    final xl = omega * l;
    final xc = c > 0 ? 1 / (omega * c) : double.infinity;
    final zReal = r;
    final zImag = xl - xc;
    final zMag = sqrt(zReal * zReal + zImag * zImag);
    final phase = atan2(zImag, zReal) * 180 / pi;

    setState(() {
      _impedance = zMag;
      _phase = phase;
      _qualityFactor = r > 0 ? xl / r : 0;
      _dissipationFactor = _qualityFactor > 0 ? 1 / _qualityFactor : 0;
      _resonanceFreq = l > 0 && c > 0 ? 1 / (2 * pi * sqrt(l * c)) : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LCR Laboratory'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: CyberColors.neonMagenta,
          labelColor: CyberColors.neonMagenta,
          unselectedLabelColor: CyberColors.textMuted,
          tabs: const [
            Tab(text: 'Calculator'),
            Tab(text: 'Bode Plot'),
            Tab(text: 'Nyquist'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCalculatorTab(),
          _buildBodeTab(),
          _buildNyquistTab(),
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
          GlassPanel(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Component Values', style: CyberTypography.headlineMedium),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _buildInputField('Resistance (Ω)', _rCtrl, 'Ω'),
                    _buildInputField('Inductance (H)', _lCtrl, 'H'),
                    _buildInputField('Capacitance (F)', _cCtrl, 'F'),
                    _buildInputField('Frequency (Hz)', _fCtrl, 'Hz'),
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
          ),
          const SizedBox(height: 24),
          GlassPanel(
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
                    ValueCard(label: 'Impedance', value: AppUtils.formatResistance(_impedance), color: CyberColors.neonCyan),
                    ValueCard(label: 'Phase', value: '${_phase.toStringAsFixed(2)}°', color: CyberColors.neonMagenta),
                    ValueCard(label: 'Quality Factor (Q)', value: _qualityFactor.toStringAsFixed(3), color: CyberColors.neonGreen),
                    ValueCard(label: 'Dissipation Factor (D)', value: _dissipationFactor.toStringAsFixed(4), color: CyberColors.neonOrange),
                    if (_resonanceFreq != null)
                      ValueCard(label: 'Resonance', value: AppUtils.formatFrequency(_resonanceFreq!), color: CyberColors.neonPurple),
                  ],
                ),
              ],
            ),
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
        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
        decoration: InputDecoration(
          labelText: label,
          suffixText: unit,
        ),
      ),
    );
  }

  Widget _buildBodeTab() {
    final r = double.tryParse(_rCtrl.text) ?? 1000;
    final l = double.tryParse(_lCtrl.text) ?? 0.001;
    final c = double.tryParse(_cCtrl.text) ?? 1e-6;

    final poles = <double>[];
    final zeros = <double>[];

    if (l > 0) zeros.add(1 / (2 * pi * l / r));
    if (c > 0) poles.add(1 / (2 * pi * r * c));

    final magPoints = GraphEngine.bodeMagnitude(poles, zeros, 1, fStart: 10, fEnd: 1e6);
    final phasePoints = GraphEngine.bodePhase(poles, zeros, fStart: 10, fEnd: 1e6);

    return Column(
      children: [
        Expanded(
          child: ChartPanel(
            title: 'Magnitude (dB)',
            xLabel: 'Frequency (Hz)',
            yLabel: 'Magnitude (dB)',
            points: magPoints,
            color: CyberColors.neonCyan,
            logScale: true,
          ),
        ),
        Expanded(
          child: ChartPanel(
            title: 'Phase (°)',
            xLabel: 'Frequency (Hz)',
            yLabel: 'Phase (°)',
            points: phasePoints,
            color: CyberColors.neonMagenta,
            logScale: true,
          ),
        ),
      ],
    );
  }

  Widget _buildNyquistTab() {
    final r = double.tryParse(_rCtrl.text) ?? 1000;
    final l = double.tryParse(_lCtrl.text) ?? 0.001;
    final c = double.tryParse(_cCtrl.text) ?? 1e-6;

    final points = <GraphPoint>[];
    for (double f = 10; f <= 1e6; f *= 1.05) {
      final omega = 2 * pi * f;
      final xl = omega * l;
      final xc = c > 0 ? 1 / (omega * c) : 0;
      final zReal = r;
      final zImag = xl - xc;
      points.add(GraphPoint(zReal, zImag));
    }

    return ChartPanel(
      title: 'Nyquist Plot — Impedance Locus',
      xLabel: 'Real(Z) — Resistance (Ω)',
      yLabel: 'Imag(Z) — Reactance (Ω)',
      points: points,
      color: CyberColors.neonPurple,
      showGrid: true,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _rCtrl.dispose();
    _lCtrl.dispose();
    _cCtrl.dispose();
    _fCtrl.dispose();
    super.dispose();
  }
}
