import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(backgroundColor: Colors.black, body: TurkBayragi()),
    );
  }
}

class TurkBayragi extends StatelessWidget {
  final double genislik;

  const TurkBayragi({super.key, this.genislik = 400});

  @override
  Widget build(BuildContext context) {
    final double yukseklik = genislik / 1.5;
    final Color bayrakKirmizisi = const Color(0xFFE30A17);
    return Center(
      child: SizedBox(
        width: genislik,
        height: yukseklik,
        child: Stack(
          children: [
            Container(
              width: genislik,
              height: yukseklik,
              color: bayrakKirmizisi,
            ),
            Positioned(
              left: yukseklik * 0.25,
              top: yukseklik * 0.25,
              child: Container(
                width: yukseklik * 0.5,
                height: yukseklik * 0.5,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: yukseklik * 0.3625,
              top: yukseklik * 0.3,
              child: Container(
                width: yukseklik * 0.4,
                height: yukseklik * 0.4,
                decoration: BoxDecoration(
                  color: bayrakKirmizisi,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: yukseklik * 0.70,
              top: yukseklik * 0.375,
              child: Transform.rotate(
                angle: -0.35, // Yıldızın ucunu hilale doğru hafifçe döndürür
                child: Icon(
                  Icons.star,
                  color: Colors.white,
                  size: yukseklik * 0.25,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
