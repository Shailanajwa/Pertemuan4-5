import 'package:flutter/material.dart';
import 'package:pertemuan_4_shaila_2306125/header_widget.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Adventure Guild"),
        backgroundColor: const Color.fromARGB(255, 255, 169, 197),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            HeaderWidget()
          ],
        ),
      ),
    );
  }
}
