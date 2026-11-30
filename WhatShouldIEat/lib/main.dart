import 'package:material_ui/material_ui.dart';

import 'dart:math';

void main() {
  runApp(BenimUygulamam());
}

class BenimUygulamam extends StatelessWidget {
  const BenimUygulamam({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 7, 251, 15),
          centerTitle: true,
          title: Text(
            "BUGÜN NE YESEM ?",
            style: TextStyle(color: Colors.black),
          ),
        ),
        body: YemekSayfasi(),
      ),
    );
  }
}

class YemekSayfasi extends StatefulWidget {
  @override
  State<YemekSayfasi> createState() => _YemekSayfasiState();
}

class _YemekSayfasiState extends State<YemekSayfasi> {
  int corbaNo = 1;
  int yemekNo = 1;
  int tatliNo = 1;

  List<String> corbaAdlari = [
    "Mercimek Çorbası",
    "Tarhana Çorbası",
    "Tavuksuyu Çorbası",
    "Düğün Çorbası",
    "Yoğurtlu Çorba",
  ];
  List<String> yemekAdlari = [
    "Karnıyarık",
    "Mantı",
    "Kurufasulye",
    "İçli köfte",
    "Izgara balık",
  ];
  List<String> tatliAdlari = [
    "Kadayıf",
    "Baklava",
    "Sütlaç",
    "Kazandibi",
    "Dondurma",
  ];

  void randomFood() {
    setState(() {
      yemekNo = Random().nextInt(5) + 1;
      corbaNo = Random().nextInt(5) + 1;
      tatliNo = Random().nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextButton(
                  onPressed: randomFood,
                  child: Image.asset("assets/images/corba_$corbaNo.jpg"),
                ),
              ),
            ),
            Text(corbaAdlari[corbaNo - 1], style: TextStyle(fontSize: 20)),
            Container(width: 200, child: Divider(color: Colors.black)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextButton(
                  onPressed: randomFood,
                  child: Image.asset("assets/images/yemek_$yemekNo.jpg"),
                ),
              ),
            ),
            Text(yemekAdlari[yemekNo - 1], style: TextStyle(fontSize: 20)),
            Container(width: 200, child: Divider(color: Colors.black)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextButton(
                  onPressed: randomFood,
                  child: Image.asset("assets/images/tatli_$tatliNo.jpg"),
                ),
              ),
            ),
            Text(tatliAdlari[tatliNo - 1], style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
