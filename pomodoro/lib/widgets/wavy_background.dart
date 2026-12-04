import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

class WavyBackground extends StatelessWidget {
  const WavyBackground({
    super.key,
    required this.child,
    this.isBreakMode = false,
  });
  final Widget child;
  final bool isBreakMode;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isBreakMode
                  ? [AppColors.geceMavisi, AppColors.turkuaz]
                  : [AppColors.lacivert, AppColors.mor, AppColors.pembe],
            ),
          ),
        ),
        Positioned.fill(
          child: CustomPaint(painter: _WavePainter(isBreakMode: isBreakMode)),
        ),
        SafeArea(child: child),
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  final bool isBreakMode;
  const _WavePainter({required this.isBreakMode});

  @override
  void paint(Canvas canvas, Size size) {
    // TODO: implement paint
    final paint1 = Paint()
      ..color = (isBreakMode ? AppColors.turkuaz : AppColors.pembe).withValues(
        alpha: 0.22,
      )
      ..style = PaintingStyle.fill;
    Path()..moveTo(0, size.height * 0.58);
    final path1 = Path()
      ..moveTo(0, size.height * 0.58)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.48,
        size.width * 0.55,
        size.height * 0.58,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.68,
        size.width,
        size.height * 0.52,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path1, paint1);
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.isBreakMode != isBreakMode;
  }
}
