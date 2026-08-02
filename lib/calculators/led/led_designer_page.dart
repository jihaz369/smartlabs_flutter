import 'package:flutter/material.dart';
import '../../../theme/colors.dart';
import '../../../theme/typography.dart';
import '../../../theme/glass.dart';
class LedDesignerPage extends StatefulWidget { const LedDesignerPage({super.key}); @override State<LedDesignerPage> createState() => _LedDesignerPageState(); }
class _LedDesignerPageState extends State<LedDesignerPage> {
  final _vSupply = TextEditingController(text: '12');
  final _vF = TextEditingController(text: '3.2');
  final _iF = TextEditingController(text: '0.02');
  final _numLeds = TextEditingController(text: '5');
  double _resistor = 0; double _power = 0;
  void _calc() { final vs = double.tryParse(_vSupply.text) ?? 0; final vf = double.tryParse(_vF.text) ?? 0; final i = double.tryParse(_iF.text) ?? 0; final n = int.tryParse(_numLeds.text) ?? 1; setState(() { _resistor = (vs - n * vf) / i; _power = i * i * _resistor; }); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('LED Designer')), body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [GlassPanel(child: Wrap(spacing: 16, runSpacing: 16, children: [_tf('Supply Voltage (V)', _vSupply), _tf('LED Vf (V)', _vF), _tf('LED If (A)', _iF), _tf('Number of LEDs', _numLeds)])), const SizedBox(height: 24), ElevatedButton(onPressed: _calc, child: const Text('CALCULATE')), const SizedBox(height: 24), GlassPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Results', style: CyberTypography.headlineMedium), const SizedBox(height: 16), Text('Series Resistor: \${_resistor.toStringAsFixed(1)} Ω', style: CyberTypography.valueDisplay), Text('Resistor Power: \${_power.toStringAsFixed(3)} W', style: CyberTypography.bodyLarge)]))])));
  Widget _tf(String l, TextEditingController c) => SizedBox(width: 250, child: TextField(controller: c, decoration: InputDecoration(labelText: l), keyboardType: TextInputType.number));
}
