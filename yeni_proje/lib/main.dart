import 'dart:async'; // Timer (zamanlayıcı) kullanmak için gerekli kütüphane

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PomodoroEkrani(),
    );
  }
}

// Ekrandaki veriler (süre) değişeceği için StatefulWidget kullanıyoruz
class PomodoroEkrani extends StatefulWidget {
  const PomodoroEkrani({super.key});

  @override
  State<PomodoroEkrani> createState() => _PomodoroEkraniState();
}

class _PomodoroEkraniState extends State<PomodoroEkrani> {
  static const int baslangicSuresi = 25 * 60; // 25 dakika (1500 saniye)
  int kalanSaniye = baslangicSuresi;
  Timer? zamanlayici;
  bool calisiyorMu = false;

  // Sayacı başlatan veya duraklatan fonksiyon
  void baslatVeyaDuraklat() {
    if (calisiyorMu) {
      zamanlayici?.cancel();
      setState(() {
        calisiyorMu = false;
      });
    } else {
      setState(() {
        calisiyorMu = true;
      });
      // Her 1 saniyede bir çalışacak zamanlayıcı
      zamanlayici = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (kalanSaniye > 0) {
          setState(() {
            kalanSaniye--; // Süreyi 1 saniye azalt ve ekranı yenile
          });
        } else {
          zamanlayici?.cancel();
          setState(() {
            calisiyorMu = false;
          });
        }
      });
    }
  }

  // Sayacı başa saran fonksiyon
  void sifirla() {
    zamanlayici?.cancel();
    setState(() {
      kalanSaniye = baslangicSuresi;
      calisiyorMu = false;
    });
  }

  // Saniyeyi "25:00" formatına çeviren yardımcı metot
  String sureyiFormatla(int toplamSaniye) {
    int dakika = toplamSaniye ~/ 60;
    int saniye = toplamSaniye % 60;
    String dakikaStr = dakika.toString().padLeft(2, '0');
    String saniyeStr = saniye.toString().padLeft(2, '0');
    return "$dakikaStr:$saniyeStr";
  }

  @override
  void dispose() {
    zamanlayici?.cancel(); // Sayfa kapanırsa zamanlayıcıyı bellekten temizle
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Center(
          child: Text(
            "Pomodoro App",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 218, 28, 28),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 218, 28, 28),
              Color.fromARGB(255, 110, 12, 12),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dairesel İlerleme Çubuğu ve Ortadaki Süre Metni
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 240,
                  height: 240,
                  child: CircularProgressIndicator(
                    value:
                        kalanSaniye /
                        baslangicSuresi, // 1.0'dan 0.0'a doğru azalır
                    strokeWidth: 10,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                  ),
                ),
                Text(
                  sureyiFormatla(kalanSaniye),
                  style: const TextStyle(
                    fontSize: 56,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),

            // Butonlar (Başlat/Duraklat ve Sıfırla)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: baslatVeyaDuraklat,
                  icon: Icon(calisiyorMu ? Icons.pause : Icons.play_arrow),
                  label: Text(
                    calisiyorMu ? "Duraklat" : "Başlat",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color.fromARGB(255, 218, 28, 28),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: sifirla,
                  icon: const Icon(
                    Icons.refresh,
                    color: Colors.white,
                    size: 32,
                  ),
                  tooltip: "Sıfırla",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
