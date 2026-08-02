import 'package:flutter/material.dart';
import '../theme/colors.dart';

class AnimatedButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const AnimatedButton({super.key, required this.label, required this.icon, required this.onPressed});

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          gradient: CyberColors.gradientCyan,
          borderRadius: BorderRadius.circular(12),
          boxShadow: _pressed ? [] : [
            BoxShadow(color: CyberColors.neonCyan.withOpacity(0.3), blurRadius: 12, spreadRadius: 2),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.icon, color: CyberColors.bgDeep, size: 20),
            const SizedBox(width: 8),
            Text(widget.label, style: const TextStyle(color: CyberColors.bgDeep, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
