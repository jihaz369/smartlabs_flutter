import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/typography.dart';
import '../../theme/glass.dart';
import '../../widgets/animated_button.dart';

class AIAdvisorPage extends StatefulWidget {
  const AIAdvisorPage({super.key});

  @override
  State<AIAdvisorPage> createState() => _AIAdvisorPageState();
}

class _AIAdvisorPageState extends State<AIAdvisorPage> {
  final _inputCtrl = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];

  void _sendMessage() {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _messages.add({
        'role': 'ai',
        'text': 'Analyzing your request: "$text"...

Recommended MOSFET: IRLZ44N
Reason: Lowest conduction loss at 12V.
Gate Driver: TC4420
Gate Resistor: 15 Ω
Flyback Diode: MBR20100
Estimated Temperature: 46°C
Estimated Efficiency: 96%',
      });
    });
    _inputCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: CyberColors.gradientDark),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text('AI Electronics Engineer', style: CyberTypography.displayMedium),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isUser = msg['role'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.6),
                    decoration: BoxDecoration(
                      color: isUser ? CyberColors.neonCyan.withOpacity(0.15) : CyberColors.bgElevated,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isUser ? CyberColors.neonCyan.withOpacity(0.4) : CyberColors.border,
                      ),
                    ),
                    child: Text(msg['text'], style: CyberTypography.bodyMedium),
                  ),
                );
              },
            ),
          ),
          GlassPanel(
            margin: const EdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputCtrl,
                    style: CyberTypography.bodyLarge,
                    maxLines: 3,
                    minLines: 1,
                    decoration: InputDecoration(
                      hintText: 'Describe your circuit: 12V, 5A motor, PWM 20kHz...',
                      hintStyle: CyberTypography.bodyLarge.copyWith(color: CyberColors.textMuted),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedButton(
                  label: 'ANALYZE',
                  icon: Icons.psychology,
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }
}
