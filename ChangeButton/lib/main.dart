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
  String buton = "";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    buton = "SOL";
                  });
                  print("Sola basıldı");
                },
                child: Container(
                  color: buton == "SOL" ? Colors.blue : Colors.grey,
                  height: 400,
                  width: 125,
                  child: buton == "SOL"
                      ? Text(
                          "AKTİF BUTON",
                          style: TextStyle(color: Colors.black),
                        )
                      : Text(
                          "PASİF BUTON",
                          style: TextStyle(color: Colors.black),
                        ),
                ),
              ),
              SizedBox(width: 100),
              TextButton(
                onPressed: () {
                  setState(() {
                    buton = "SAĞ";
                  });
                  print("Sağa basıldı");
                },
                child: Container(
                  color: buton == "SAĞ" ? Colors.blue : Colors.grey,
                  height: 400,
                  width: 125,
                  child: buton == "SAĞ"
                      ? Text(
                          "AKTİF BUTON",
                          style: TextStyle(color: Colors.black),
                        )
                      : Text(
                          "PASİF BUTON",
                          style: TextStyle(color: Colors.black),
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
