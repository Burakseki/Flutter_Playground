import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// Uygulama genelinde kullanılan buzlu cam (Glassmorphism) kart bileşeni
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    this.borderRadius = 20,
  });

  @override
  Widget build(BuildContext context) {
    // Bulanıklık efektinin yuvarlatılmış köşelerden dışarı taşmasını engeller
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      // Arkadaki renkleri bulanıklaştırarak buzlu cam dokusu verir
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.kartDolgu,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: AppColors.kartCerceve, width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }
}
