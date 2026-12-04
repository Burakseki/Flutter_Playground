import 'package:material_ui/material_ui.dart';

class TomatoIcon extends StatelessWidget {
  final double size;

  const TomatoIcon({super.key, this.size = 84});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _TomatoPainter()),
    );
  }
}

class _TomatoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Domates Gövdesi (Mat mercan-pembe gradyan)
    final bodyRect = Rect.fromLTWH(w * 0.1, h * 0.22, w * 0.8, h * 0.72);
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFF06A6E), Color(0xFFD84654)],
      ).createShader(bodyRect)
      ..style = PaintingStyle.fill;

    // Hafif üstten basık organik domates formu
    final bodyPath = Path()
      ..moveTo(w * 0.5, h * 0.26)
      ..cubicTo(w * 0.22, h * 0.20, w * 0.08, h * 0.42, w * 0.12, h * 0.66)
      ..cubicTo(w * 0.16, h * 0.88, w * 0.36, h * 0.94, w * 0.5, h * 0.94)
      ..cubicTo(w * 0.64, h * 0.94, w * 0.84, h * 0.88, w * 0.88, h * 0.66)
      ..cubicTo(w * 0.92, h * 0.42, w * 0.78, h * 0.20, w * 0.5, h * 0.26)
      ..close();

    canvas.drawPath(bodyPath, bodyPaint);

    // 2. Yeşil Yapraklar ve Sap (Mat adaçayı yeşili)
    final leafPaint = Paint()
      ..color = const Color(0xFF6A9C58)
      ..style = PaintingStyle.fill;

    final leafPath = Path()
      // Orta dik sap
      ..moveTo(w * 0.47, h * 0.27)
      ..lineTo(w * 0.48, h * 0.12)
      ..lineTo(w * 0.53, h * 0.12)
      ..lineTo(w * 0.53, h * 0.27)
      // Sağ yaprak
      ..quadraticBezierTo(w * 0.66, h * 0.20, w * 0.73, h * 0.29)
      ..quadraticBezierTo(w * 0.62, h * 0.31, w * 0.54, h * 0.31)
      // Orta alt yaprak ucu
      ..lineTo(w * 0.50, h * 0.38)
      ..lineTo(w * 0.46, h * 0.31)
      // Sol yaprak
      ..quadraticBezierTo(w * 0.38, h * 0.31, w * 0.27, h * 0.29)
      ..quadraticBezierTo(w * 0.34, h * 0.20, w * 0.47, h * 0.27)
      ..close();

    canvas.drawPath(leafPath, leafPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
