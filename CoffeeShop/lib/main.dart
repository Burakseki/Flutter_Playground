import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 146, 100, 83),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 80,
                  backgroundImage: AssetImage("assets/images/kahve.jpeg"),
                ),
                Text(
                  "Kahveci Burak",
                  style: TextStyle(
                    fontSize: 50,
                    color: Colors.brown[1000],
                    fontFamily: "Caudex",
                  ),
                ),
                Text(
                  "Şehrin En İyi Kahveleri",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                Container(width: 200, child: Divider(height: 30)),
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 50),
                  color: Colors.brown[900],
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(Icons.mail, color: Colors.white),
                        SizedBox(width: 10),
                        Text(
                          "kahveci@burak.com",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 50),
                  color: Colors.brown[900],
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(Icons.call, color: Colors.white),
                        SizedBox(width: 10),
                        Text(
                          "+90 555 55 55",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        //Update
      ),
    );
  }
}
