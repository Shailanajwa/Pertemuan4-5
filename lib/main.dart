import 'package:flutter/material.dart';
import 'package:pertemuan_4_shaila_2306125/chip_widget.dart';
import 'package:pertemuan_4_shaila_2306125/header_widget.dart';
import 'package:pertemuan_4_shaila_2306125/quest.widget.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> questList = [
      {
        "title": "Login Dulu Gak Sih !",
        "reward": "100 XP",
      },
      {
        "title": "Gas Kerjain 1 Misi !",
        "reward": "200 XP",
      },
      {
        "title": "Racunin Temen Biar Ikut !",
        "reward": "300 XP",
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 240, 243), 
      appBar: AppBar(
        title: Text("Adventure Guild"),
        backgroundColor: const Color.fromARGB(255, 255, 169, 197),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            HeaderWidget(
              name: "Shaila",
              role: "Cantik",
              level: 1000,
            ),
            SizedBox(height: 8),
            Row(
              spacing: 8,
              children: [
                ChipWidget(
                  icon : Icons.favorite,
                  label: "HP",
                  value: 999,
                  backgroundColor: const Color.fromARGB(255, 66, 2, 23).withAlpha(90),
                  borderColor: const Color.fromARGB(255, 203, 62, 109),
                ),
                ChipWidget(
                  icon: Icons.shield,
                  label: "DEF",
                  value: 100,
                  backgroundColor: const Color.fromARGB(255, 66, 2, 23).withAlpha(90),
                  borderColor: const Color.fromARGB(255, 203, 62, 109),
                ),
                ChipWidget(
                  icon: Icons.water_drop,
                  label: "DMG",
                  value: 999,
                  backgroundColor: const Color.fromARGB(255, 66, 2, 23).withAlpha(90),
                  borderColor: const Color.fromARGB(255, 203, 62, 109),
                ),
              ],
            ),
            
            SizedBox(height: 20),
            Text("Game Struick's ",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
            ),

            SizedBox(height: 10),

            Column(
              children: questList.map((quest) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10), 
                  child: QuestWidget(
                    title: quest["title"],
                    reward: quest["reward"],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}