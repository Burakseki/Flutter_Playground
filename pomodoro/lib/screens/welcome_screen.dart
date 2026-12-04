import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../core/app_theme.dart';
import '../widgets/wavy_background.dart';
import '../widgets/tomato_icon.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WavyBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // İkon / Emoji alanı (daha sonra özel domates illüstrasyonu ile değiştirebiliriz)
              const TomatoIcon(size: 96),
              const SizedBox(height: 24),
              // Ana Başlık
              const Text(
                'Pomodoro',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              // Alt Başlık
              const Text(
                'Focus. Get more done.',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const Spacer(flex: 3),
              // Gradyanlı "Başlayalım" Butonu
              GestureDetector(
                onTap: () {
                  // Bir sonraki adımda Zamanlayıcı (TimerScreen) sayfasına geçişi buraya bağlayacağız
                },
                child: Container(
                  width: double.infinity,
                  height: 58,
                  decoration: BoxDecoration(
                    gradient: AppColors.butonGradyani,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Başlayalım',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1138),
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        LucideIcons.chevronRight,
                        color: Color(0xFF1A1138),
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
