import 'package:flutter/material.dart';

import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String falMetni = "TIKLA FALIN GELSİN";

  List<String> askFallari = [
    "AŞK: Bugün kalbinin sesini dinlemelisin, güzel bir gelişme kapıda.",
    "AŞK: İlişkinde iletişim kurmak her şeyi çözecek, sabırlı ol.",
    "AŞK: Beklenmedik bir karşılaşma gününü güzelleştirebilir.",
  ];
  List<String> paraFallari = [
    "PARA: Harcamalarına dikkat etmen gereken bir dönemdesin.",
    "PARA: Yakında eline beklemediğin bir miktar para geçebilir.",
    "PARA: Yeni bir iş veya proje fikri sana kazanç sağlayacak.",
  ];
  List<String> gunlukTavsiyeler = [
    "TAVSİYE: Bugün kendine biraz zaman ayır ve dinlen.",
    "TAVSİYE: Ertelediğin o işe başlamak için en doğru gün bugün.",
    "TAVSİYE: Küçük detaylara takılma, büyük resme odaklan.",
  ];

  void falGetir(List<String> secilenListe) {
    int rastgeleSayi = Random().nextInt(secilenListe.length);
    setState(() {
      falMetni = secilenListe[rastgeleSayi];
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 203, 8, 210),
          appBar: AppBar(
            title: Center(
              child: Text(
                "GÜNÜN FALI",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            backgroundColor: const Color.fromARGB(168, 124, 0, 97),
          ),
          body: Column(
            children: [
              SizedBox(height: 100),
              Center(child: Image.asset("assets/images/falci.png", width: 150)),
              SizedBox(height: 50),
              //1.kutu
              GestureDetector(
                onTap: () {
                  falGetir(askFallari);
                },
                child: Container(
                  width: 250,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.favorite, color: Colors.red),
                      SizedBox(width: 20),
                      Text(
                        "AŞK DURUMU",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              //2.kutu
              GestureDetector(
                onTap: () {
                  falGetir(paraFallari);
                },
                child: Container(
                  width: 250,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.attach_money, color: Colors.green),
                      SizedBox(width: 20),
                      Text(
                        "PARA DURUMU",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              //3.kutu
              GestureDetector(
                onTap: () {
                  falGetir(gunlukTavsiyeler);
                },
                child: Container(
                  width: 250,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.explore, color: Colors.blue),
                      SizedBox(width: 20),
                      Text(
                        "GÜNLÜK TAVSİYE",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  falMetni,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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
