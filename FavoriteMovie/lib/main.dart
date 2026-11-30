import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Favori filmim"),
          backgroundColor: Colors.black,
          foregroundColor: Colors.amber,
        ),
        body: Center(child: Image.asset("assets/images.jpg")),
      ),
    );
  }
}
