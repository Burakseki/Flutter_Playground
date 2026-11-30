import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int soruNo = 0;
  String yazi = "";
  List<String> sorular = [
    "Dünya Güneş'in etrafında döner.",
    "Su deniz seviyesinde 50 derecede kaynar.",
    "İnsan vücudundaki en büyük organ deridir.",
    "Ahtapotların üç tane kalbi vardır.",
    "Işık sesten daha yavaş hareket eder.",
    "Türkiye'nin başkenti İstanbul'dur.",
    "Balinalar birer balık türüdür.",
    "Penguenler uçamayan kuşlardır.",
    "Ay, Dünya'nın tek doğal uydusudur.",
    "Güneş sistemindeki en büyük gezegen Mars'tır.",
  ];

  List<bool> cevaplar = [
    true,
    false,
    true,
    true,
    false,
    false,
    false,
    true,
    true,
    false,
  ];

  void cevabiKontrolEt(bool kullaniciSecimi) {
    setState(() {
      // 1. Kullanıcının seçimi doğru cevaba eşit mi kontrol et
      if (cevaplar[soruNo] == kullaniciSecimi) {
        secimler.add(
          const Icon(Icons.mood, color: Colors.greenAccent, size: 30),
        );
      } else {
        secimler.add(
          const Icon(Icons.mood_bad, color: Colors.redAccent, size: 30),
        );
      }

      // 2. Liste bitmediyse sonraki soruya geç, bittiyse başa (0'a) dön
      if (soruNo < sorular.length - 1) {
        soruNo++;
      } else {
        soruNo = 0;
        secimler.clear();
      }
    });
  }

  List<Widget> secimler = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.blueAccent,
          appBar: AppBar(
            backgroundColor: const Color.fromARGB(255, 54, 54, 54),
            centerTitle: true,
            title: Text("Bilgi Testi", style: TextStyle(color: Colors.amber)),
          ),
          body: Padding(
            padding: const EdgeInsets.only(left: 30, right: 30, bottom: 100),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      sorular[soruNo],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.start, // Sol tarafa yaslar
                  children: secimler,
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        cevabiKontrolEt(false);
                      },
                      child: Container(
                        child: Icon(Icons.thumb_down, color: Colors.white),
                        color: const Color.fromARGB(173, 255, 17, 0),
                        width: 150,
                        height: 50,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        cevabiKontrolEt(true);
                      },
                      child: Container(
                        child: Icon(Icons.thumb_up, color: Colors.white),
                        color: const Color.fromARGB(168, 1, 255, 9),
                        width: 150,
                        height: 50,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
