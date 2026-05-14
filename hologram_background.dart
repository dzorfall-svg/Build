import 'package:flutter/material.dart';
import '../screens/login_screen.dart'; // Untuk HologramGridPainter

class HologramBackground extends StatelessWidget {
  const HologramBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF001428),
            Color(0xFF002856),
            Color(0xFF001F3F),
            Color(0xFF003366),
          ],
          stops: [0.0, 0.3, 0.6, 1.0],
        ),
      ),
      child: CustomPaint(
        painter: HologramGridPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}
